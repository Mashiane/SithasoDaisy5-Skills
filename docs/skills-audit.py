#!/usr/bin/env python3
"""
skills-audit.py — deterministic structural audit for the SithasoDaisy5-Skills suite.

Companion to docs/SKILLS-REVIEW-2026-12-09.md. Python 3.9+, stdlib only.
It checks only what can be proven from this repository (no framework checkout needed):

  A. manifests + skills-registry cross-consistency (versions, ids, deps, keywords)
  B. SKILL.md frontmatter (name == directory, description length, YAML safety)
  C. relative Markdown links (files) and heading anchors (fragments)
  D. citation integrity (RULE-* / NEG-* / DI-* referenced vs defined)
  E. component corpus consistency (docs vs registry/provenance/summary/manifest/index)
  F. generated-doc drift (version strings, counts quoted in prose)
  G. file hygiene (UTF-8 BOM, trailing whitespace, over-long prose lines)
  H. dead weight (scripts and references that nothing links to)
  I. external tooling references that do not exist in this tree

Usage:
    python3 docs/skills-audit.py              # human report
    python3 docs/skills-audit.py --strict     # exit 1 on any FAIL finding
    python3 docs/skills-audit.py --json       # machine-readable findings
"""

from __future__ import annotations

import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SKILLS = os.path.join(ROOT, "skills")

findings: list[dict] = []


def add(sev: str, check: str, subject: str, detail: str) -> None:
    findings.append({"sev": sev, "check": check, "subject": subject, "detail": detail})


def rel(p: str) -> str:
    return os.path.relpath(p, ROOT).replace(os.sep, "/")


def md_files() -> list[str]:
    out = []
    for dp, dn, fn in os.walk(ROOT):
        dn[:] = [d for d in dn if d not in {".git", "__pycache__", "node_modules", "docs"}]
        for f in fn:
            if f.endswith(".md"):
                out.append(os.path.join(dp, f))
    return sorted(out)


def read(p: str) -> str:
    return open(p, encoding="utf-8", errors="replace").read()


def skill_dirs() -> list[str]:
    return sorted(
        d for d in os.listdir(SKILLS)
        if os.path.isdir(os.path.join(SKILLS, d)) and os.path.isfile(os.path.join(SKILLS, d, "SKILL.md"))
    )


def frontmatter(path: str) -> dict:
    txt = read(path)
    if not txt.startswith("---"):
        return {}
    block = txt.split("---", 2)[1]
    out = {}
    for line in block.splitlines():
        m = re.match(r"^([A-Za-z_][\w-]*):\s*(.*)$", line)
        if m:
            out[m.group(1)] = m.group(2).strip()
    return out


def slug(heading: str) -> str:
    h = heading.strip().lower().replace("`", "")
    h = re.sub(r"[^\w\s-]", "", h)
    return re.sub(r"\s+", "-", h).strip("-")


# ── A. manifests ────────────────────────────────────────────────────────────
def check_manifests() -> None:
    plugin = json.load(open(os.path.join(ROOT, "plugin.json"), encoding="utf-8"))
    mkt = json.load(open(os.path.join(ROOT, ".claude-plugin", "marketplace.json"), encoding="utf-8"))
    cplug = json.load(open(os.path.join(ROOT, ".claude-plugin", "plugin.json"), encoding="utf-8"))
    registry = json.load(open(os.path.join(SKILLS, "skills-registry.json"), encoding="utf-8"))

    dirs = set(skill_dirs())
    for label, names in (
        ("plugin.json skills", set(plugin.get("skills", []))),
        ("skills-registry.json ids", {s["id"] for s in registry["skills"]}),
    ):
        if names != dirs:
            add("FAIL", "A/manifest", label,
                f"does not match skill directories; only-in-manifest={sorted(names - dirs)} only-on-disk={sorted(dirs - names)}")

    versions = {
        "plugin.json": plugin.get("version"),
        ".claude-plugin/plugin.json": cplug.get("version"),
        ".claude-plugin/marketplace.json": mkt["plugins"][0].get("version"),
        "skills-registry.json": sorted({s.get("version") for s in registry["skills"]}),
    }
    flat = {v[0] if isinstance(v, list) else v for v in versions.values()}
    if len(flat) != 1:
        add("FAIL", "A/version", "package version", f"manifests disagree: {versions}")

    ids = {s["id"] for s in registry["skills"]}
    for s in registry["skills"]:
        for key in ("depends", "recommends"):
            bad = [d for d in s.get(key, []) if d not in ids]
            if bad:
                add("FAIL", "A/depends", s["id"], f"{key} names unknown skills: {bad}")

    # frontmatter triggers vs registry keywords (two sources of truth for routing)
    for s in registry["skills"]:
        fm = frontmatter(os.path.join(SKILLS, s["id"], "SKILL.md"))
        trig = {x.strip() for x in fm.get("triggers", "").split(",") if x.strip()}
        kw = set(s.get("keywords", []))
        if trig != kw:
            add("WARN", "A/routing", s["id"],
                f"frontmatter triggers != registry keywords (only-fm={sorted(trig - kw)}, only-reg={sorted(kw - trig)})")

    # keyword collisions that make deterministic routing ambiguous
    owners: dict[str, list[str]] = {}
    for s in registry["skills"]:
        for k in s.get("keywords", []):
            owners.setdefault(k, []).append(s["id"])
    for a, sa in owners.items():
        for b, sb in owners.items():
            if a != b and a in b and set(sa) != set(sb):
                add("WARN", "A/routing", f"{a!r} ⊂ {b!r}", f"{sa} vs {sb} — substring collision in trigger matching")


# ── B. frontmatter ──────────────────────────────────────────────────────────
def check_frontmatter() -> None:
    for d in skill_dirs():
        p = os.path.join(SKILLS, d, "SKILL.md")
        fm = frontmatter(p)
        if not fm:
            add("FAIL", "B/frontmatter", d, "no YAML frontmatter")
            continue
        if fm.get("name") != d:
            add("FAIL", "B/frontmatter", d, f"name '{fm.get('name')}' != directory '{d}'")
        desc = fm.get("description", "")
        if not desc:
            add("FAIL", "B/frontmatter", d, "missing description")
        elif len(desc) > 1024:
            add("FAIL", "B/frontmatter", d, f"description {len(desc)} chars (>1024 limit)")
        elif len(desc) > 500:
            add("WARN", "B/frontmatter", d, f"description {len(desc)} chars — long for a routing line")
        elif ": " in desc:
            add("WARN", "B/frontmatter", d, "unquoted description contains ': ' (YAML hazard)")
        extra = set(fm) - {"name", "description", "metadata", "license", "allowed-tools"}
        if extra:
            add("WARN", "B/frontmatter", d, f"non-standard frontmatter keys: {sorted(extra)}")


# ── C. links and anchors ────────────────────────────────────────────────────
def check_links() -> None:
    n_links = 0
    for p in md_files():
        txt = read(p)
        for m in re.finditer(r"\[([^\]]*)\]\(([^)\s]+)\)", txt):
            target = m.group(2)
            if target.startswith(("http://", "https://", "mailto:", "#")):
                continue
            path, _, frag = target.partition("#")
            n_links += 1
            if not path:
                continue
            full = os.path.normpath(os.path.join(os.path.dirname(p), path))
            if not os.path.exists(full):
                add("FAIL", "C/link", rel(p), f"broken relative link -> {target}")
                continue
            if frag and full.endswith(".md"):
                anchors = {slug(h) for h in re.findall(r"^#+\s+(.*)$", read(full), re.M)}
                anchors |= set(re.findall(r'<a id="([^"]+)"', read(full)))
                if frag not in anchors:
                    add("FAIL", "C/anchor", rel(p), f"broken heading anchor -> {target}")
    add("INFO", "C/link", "relative links", f"{n_links} checked")


# ── D. citation integrity ───────────────────────────────────────────────────
def check_citations() -> None:
    # ENGINEERING-CONSTITUTION.md shows illustrative IDs in a traceability example
    # (REQ-001 -> FEATURE-002 -> RULE-004); it is governance prose, not a citation source.
    corpus = "\n".join(read(p) for p in md_files() if not p.endswith("ENGINEERING-CONSTITUTION.md"))
    defs = {
        "RULE": read(os.path.join(SKILLS, "sithasodaisy5", "references", "rules-enforcer.md")),
        "NEG": read(os.path.join(SKILLS, "sithasodaisy5", "references", "negative-knowledge.md")),
        "DI": read(os.path.join(SKILLS, "sithasodaisy5", "references", "design-intelligence.md")),
    }
    patterns = {
        "RULE": r"RULE-[A-Z]+-\d{3}",
        "NEG": r"NEG-\d{3}",
        "DI": r"DI-\d{1,2}",
    }
    for prefix, text in defs.items():
        pat = rf"\b({patterns[prefix]})\b"
        cited = set(re.findall(pat, corpus))
        defined = set(re.findall(pat, text))
        for c in sorted(cited - defined):
            add("FAIL", "D/citation", c, f"cited but not defined in the canonical {prefix} document")
        add("INFO", "D/citation", prefix, f"{len(cited)} cited, {len(defined)} defined")


# ── E. component corpus ─────────────────────────────────────────────────────
def check_components() -> None:
    base = os.path.join(SKILLS, "sithasodaisy5")
    comp_dir = os.path.join(base, "components")
    unused_dir = os.path.join(comp_dir, "_unused")
    docs = {f[:-3] for f in os.listdir(comp_dir) if f.endswith(".md")}
    prov = json.load(open(os.path.join(base, "references", "component-provenance.json"), encoding="utf-8"))
    entries = prov["components"]
    reg = {v.get("registry-name", k) for k, v in entries.items()}
    summary = json.load(open(os.path.join(base, "references", "component-summary.json"), encoding="utf-8"))
    summ = {c["name"] for c in summary["components"]}

    add("INFO", "E/corpus", "counts", f"docs={len(docs)} provenance={len(entries)} summary={len(summ)} registry={len(reg)}")

    # check-contract.ps1 mirrors this: 1:1 normalized ModuleN= <-> components/*.md
    for name in sorted(docs - reg):
        add("FAIL", "E/orphan", name,
            "component doc with no registered module — check-contract.ps1 reports this as an extra (G3/G8 blocked)")
    for name in sorted(reg - docs):
        add("FAIL", "E/missing", name, "registered module with no component doc — check-contract.ps1 FAIL")
    for name in sorted(docs - summ):
        add("WARN", "E/summary", name, "component doc missing from component-summary.json (stale generated artifact)")

    # documented props must exist in the extraction
    for name, d in entries.items():
        doc = os.path.join(base, d.get("doc", ""))
        if not os.path.isfile(doc):
            continue
        txt = read(doc)
        sech = re.search(r"## Designer Properties\n(.*?)(?=\n## )", txt, re.S)
        if not sech:
            continue
        rows = set(re.findall(r"^\| `(\w+)` \|", sech.group(1), re.M))
        invented = sorted(rows - set(d.get("props", [])))
        if invented:
            add("WARN", "E/prop", name, f"documented designer props absent from provenance extraction: {invented}")

    # documented setters/getters must exist in the extraction
    for name, d in entries.items():
        doc = os.path.join(base, d.get("doc", ""))
        if not os.path.isfile(doc):
            continue
        txt = read(doc)

        def section(title: str) -> str:
            m = re.search(rf"## {title} \((\d+)\)\n(.*?)(?=\n## |\Z)", txt, re.S)
            return m.group(2) if m else ""

        ds = {s.lower() for s in re.findall(r"`(set\w+)\(", section("Key Setters"))}
        dg = {s.lower() for s in re.findall(r"`(get\w+)\(", section("Getters"))}
        bad_s = sorted(ds - {s.lower() for s in d.get("setters", [])})
        bad_g = sorted(dg - {s.lower() for s in d.get("getters", [])})
        if bad_s or bad_g:
            add("WARN", "E/member", name, f"documented setters/getters absent from provenance: setters={bad_s} getters={bad_g}")

    # component index coverage
    idx = read(os.path.join(base, "references", "component-index.md"))
    for name in sorted(docs - {c for c in docs if re.search(rf"\b{re.escape(c)}\b", idx)}):
        add("WARN", "E/index", name, "component doc not referenced from component-index.md")

    if os.path.isdir(unused_dir):
        add("INFO", "E/corpus", "_unused", f"{len(os.listdir(unused_dir))} unregistered notes (excluded from the 1:1 contract)")


# ── F. generated-doc drift ──────────────────────────────────────────────────
def check_drift() -> None:
    registry = json.load(open(os.path.join(SKILLS, "skills-registry.json"), encoding="utf-8"))
    pkg = registry["skills"][0].get("version")
    for d in skill_dirs():
        txt = read(os.path.join(SKILLS, d, "SKILL.md"))
        for m in re.finditer(r"^\s*version:\s*([\w.\-]+)\s*$", txt, re.M):
            if m.group(1) != pkg:
                add("FAIL", "F/drift", d, f"inline metadata version {m.group(1)} != package {pkg}")

    base = os.path.join(SKILLS, "sithasodaisy5")
    docs = len([f for f in os.listdir(os.path.join(base, "components")) if f.endswith(".md")])
    refs = len([f for f in os.listdir(os.path.join(base, "references")) if f.endswith(".md")])
    main = read(os.path.join(base, "SKILL.md"))
    claimed_ui = set(re.findall(r"(\d{3}) (?:registered )?`?SDUI5\*`? UI classes", main))
    claimed_ui |= set(re.findall(r"\*\*UI components\*\*: (\d{3})", main))
    prov = json.load(open(os.path.join(base, "references", "component-provenance.json"), encoding="utf-8"))
    real_ui = prov["ui-registered"]
    for c in claimed_ui:
        if int(c) != real_ui:
            add("FAIL", "F/drift", "sithasodaisy5/SKILL.md", f"claims {c} UI classes, framework registry has {real_ui}")
    add("INFO", "F/drift", "corpus", f"{docs} component docs, {refs} reference docs")

    readme = read(os.path.join(ROOT, "README.md"))
    for claim in re.findall(r"# (\d+) Architecture, Token", readme):
        if int(claim) != refs:
            add("WARN", "F/drift", "README.md", f"claims {claim} reference docs, directory has {refs} .md")
    for claim in re.findall(r"# (\d+) reference guides", readme):
        if int(claim) != docs:
            add("WARN", "F/drift", "README.md", f"claims {claim} component guides, directory has {docs}")


# ── G. hygiene ──────────────────────────────────────────────────────────────
def check_hygiene() -> None:
    for p in md_files():
        raw = open(p, "rb").read()
        if raw.startswith(b"\xef\xbb\xbf"):
            add("FAIL", "G/encoding", rel(p), "UTF-8 BOM (RULE-ENCODING-001)")
        lines = raw.decode("utf-8", "replace").splitlines()
        trailing = [i for i, ln in enumerate(lines, 1) if ln != ln.rstrip()]
        if trailing:
            add("WARN", "G/whitespace", rel(p), f"{len(trailing)} line(s) with trailing whitespace")
        in_fm = False
        in_fence = False
        long_lines = []
        for i, ln in enumerate(lines, 1):
            if i == 1 and ln.strip() == "---":
                in_fm = True
                continue
            if in_fm:
                if ln.strip() == "---":
                    in_fm = False
                continue
            if ln.startswith("```"):
                in_fence = not in_fence
                continue
            if in_fence or ln.startswith(("|", "    ")) or ln.lstrip().startswith(("#", "-", "*", ">", "!", "<")):
                continue
            if len(ln) > 300:
                long_lines.append(i)
        if long_lines:
            add("WARN", "G/longline", rel(p), f"{len(long_lines)} prose line(s) >300 chars")


# ── H. dead weight ──────────────────────────────────────────────────────────
def check_dead_weight() -> None:
    corpus = "\n".join(read(p) for p in md_files())
    base = os.path.join(SKILLS, "sithasodaisy5")
    sk = read(os.path.join(base, "SKILL.md"))
    for name in sorted(os.listdir(os.path.join(base, "references"))):
        if name.endswith(".md") and name not in sk and name != "sd5-primer.md":
            add("WARN", "H/nav", f"references/{name}", "not linked from sithasodaisy5/SKILL.md (discoverability gap)")
    for name in ("patterns.md", "cheatsheet.md", "glossary.md", "component-creation-patterns.md"):
        if name not in sk:
            add("WARN", "H/nav", name, "top-level supporting doc not linked from SKILL.md")
    script_root = os.path.join(SKILLS, "sd5-web-verify", "scripts")
    for dp, dn, fn in os.walk(script_root):
        dn[:] = [d for d in dn if d != "__pycache__"]
        for f in fn:
            if not f.endswith((".py", ".ps1")):
                continue
            if f not in corpus:
                add("WARN", "H/script", rel(os.path.join(dp, f)), "not mentioned in any Markdown doc")


# ── I. external tooling references ──────────────────────────────────────────
def check_external_refs() -> None:
    corpus = "\n".join(read(p) for p in md_files())
    names = set(re.findall(r"`(?:tools/|eval/)?([\w-]+\.(?:ps1|py))`", corpus))
    for n in sorted(names):
        hits = [os.path.join(dp, f) for dp, dn, fn in os.walk(ROOT) if ".git" not in dp for f in fn if f == n]
        if not hits:
            add("WARN", "I/external", n, "referenced as runnable tooling but absent from this repository")
    for d in ("tools", "eval", "AIExamples", "dist", "audit"):
        if re.search(rf"\b{d}/", corpus) and not os.path.isdir(os.path.join(ROOT, d)):
            add("WARN", "I/external", d + "/", "directory referenced in docs but absent from this repository")


def main() -> int:
    check_manifests()
    check_frontmatter()
    check_links()
    check_citations()
    check_components()
    check_drift()
    check_hygiene()
    check_dead_weight()
    check_external_refs()

    if "--json" in sys.argv:
        print(json.dumps(findings, indent=2))
    else:
        order = {"FAIL": 0, "WARN": 1, "INFO": 2}
        for f in sorted(findings, key=lambda x: (order[x["sev"]], x["check"], x["subject"])):
            if f["sev"] == "INFO":
                continue
            print(f"[{f['sev']}] {f['check']:<14} {f['subject']}\n        {f['detail']}")
        counts = {k: sum(1 for f in findings if f["sev"] == k) for k in ("FAIL", "WARN", "INFO")}
        print(f"\nSUMMARY  FAIL={counts['FAIL']}  WARN={counts['WARN']}  INFO={counts['INFO']}")
        for f in findings:
            if f["sev"] == "INFO":
                print(f"  INFO {f['check']:<14} {f['subject']}: {f['detail']}")

    if "--strict" in sys.argv and any(f["sev"] == "FAIL" for f in findings):
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
