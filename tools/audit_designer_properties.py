#!/usr/bin/env python3
"""Audit #DesignerProperty defaults and trap categories across registered SithasoDaisy5 modules.

Reads live `.bas` modules listed in SithasoDaisy5.b4j when available (so DefaultValue and
Description are measured directly from framework source), and falls back to
skills/sithasodaisy5/references/component-properties.json when run offline without a framework checkout.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO_ROOT = HERE.parent
DEFAULT_B4J = Path(r"C:\b4j\workspace\0SithasoDaisy5\SithasoDaisy5.b4j")
DEFAULT_CORPUS = REPO_ROOT / "skills" / "sithasodaisy5" / "references" / "component-properties.json"
DEFAULT_OUT = HERE / "designer_properties_audit.json"

RE_MODULE = re.compile(r"^Module\d+=(.+)$")
RE_DP = re.compile(r"^\s*#DesignerProperty:\s*(.+)$", re.I)

BENIGN_STRING_DEFAULTS = {
    "", "auto", "none", "default", "solid", "md", "sm", "lg", "xs", "xl",
    "theme", "0", "true", "false", "center", "left", "right", "top", "bottom",
    "normal", "full", "px", "rem", "readme", "parentid",
}
CONTENT_KEY_HINTS = (
    "text", "title", "label", "placeholder", "caption", "message",
    "heading", "content", "legend", "filename", "bankname", "cardholder",
)
OPT_OUT_BOOL_HINTS = ("disabled", "loading", "readonly", "hidden", "isdisabled")
SIZE_KEY_HINTS = ("width", "height", "size", "margin", "padding")


def parse_directive(body: str) -> dict[str, str]:
    matches = list(
        re.finditer(
            r"(?:^|,\s*)(Key|DisplayName|FieldType|DefaultValue|Description|List|MinRange|MaxRange)\s*:\s*",
            body,
            re.I,
        )
    )
    out: dict[str, str] = {}
    for i, m in enumerate(matches):
        start = m.end()
        end = matches[i + 1].start() if i + 1 < len(matches) else len(body)
        out[m.group(1).lower()] = body[start:end].strip().rstrip(",").strip()
    return out


def resolve_registered_modules(b4j_path: Path) -> dict[str, Path]:
    b4j_dir = b4j_path.parent
    mod_paths: dict[str, Path] = {}
    for line in b4j_path.read_text(encoding="utf-8-sig").splitlines():
        m = RE_MODULE.match(line.strip())
        if not m:
            continue
        raw = m.group(1).strip().split("|")[-1]
        p = Path(raw)
        p = p.resolve() if p.is_absolute() else (b4j_dir / raw).resolve()
        bas = p if p.suffix.lower() == ".bas" else p.with_suffix(".bas")
        mod_paths[bas.stem] = bas
    return dict(sorted(mod_paths.items()))


def audit_from_source(b4j_path: Path) -> dict:
    mods = resolve_registered_modules(b4j_path)
    content_traps = []
    structural_false = []
    size_defaults = []
    total_props = 0
    mods_with_props = 0

    for mod_name, bas_path in mods.items():
        if not bas_path.is_file():
            continue
        mod_count = 0
        for line in bas_path.read_text(encoding="utf-8-sig", errors="replace").splitlines():
            dm = RE_DP.match(line)
            if not dm:
                continue
            parsed = parse_directive(dm.group(1))
            key = parsed.get("key", "")
            if not key or key.lower() in ("readme", "parentid"):
                if key:
                    mod_count += 1
                    total_props += 1
                continue
            mod_count += 1
            total_props += 1
            key_l = key.lower()
            ftype = parsed.get("fieldtype", "").lower()
            dval = parsed.get("defaultvalue", "")
            dval_l = dval.strip().lower()
            desc = parsed.get("description", "")

            if ftype == "string" and dval.strip() and dval_l not in BENIGN_STRING_DEFAULTS:
                if any(h in key_l for h in CONTENT_KEY_HINTS):
                    content_traps.append({"component": mod_name, "key": key, "default": dval, "description": desc})
            if ftype == "boolean" and dval_l == "false":
                if not any(h in key_l for h in OPT_OUT_BOOL_HINTS):
                    structural_false.append({"component": mod_name, "key": key, "default": dval, "description": desc})
            if any(h in key_l for h in SIZE_KEY_HINTS) and dval.strip() and dval_l not in ("", "none", "auto", "0"):
                size_defaults.append({"component": mod_name, "key": key, "default": dval, "description": desc})

        if mod_count > 0:
            mods_with_props += 1

    return {
        "mode": "live-source",
        "modulesScanned": len(mods),
        "modulesWithDesignerProperties": mods_with_props,
        "totalDesignerProperties": total_props,
        "contentTrapsCount": len(content_traps),
        "structuralFalseFlagsCount": len(structural_false),
        "sizeDefaultsCount": len(size_defaults),
        "contentTraps": content_traps,
        "structuralFalse": structural_false,
        "sizeDefaults": size_defaults,
    }


def audit_from_corpus(corpus_path: Path) -> dict:
    data = json.loads(corpus_path.read_text(encoding="utf-8-sig"))
    components = data.get("components", {})
    total_props = sum(len(v.get("designer", [])) for v in components.values() if isinstance(v, dict))
    mods_with_props = sum(1 for v in components.values() if isinstance(v, dict) and v.get("designer"))
    return {
        "mode": "offline-corpus-counts-only",
        "modulesScanned": len(components),
        "modulesWithDesignerProperties": mods_with_props,
        "totalDesignerProperties": total_props,
        "contentTrapsCount": None,
        "structuralFalseFlagsCount": None,
        "sizeDefaultsCount": None,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Audit SithasoDaisy5 designer properties.")
    parser.add_argument("--b4j", default=str(DEFAULT_B4J), help="Path to SithasoDaisy5.b4j")
    parser.add_argument("--corpus", default=str(DEFAULT_CORPUS), help="Fallback component-properties.json")
    parser.add_argument("--out", default="", help="Optional JSON output path")
    args = parser.parse_args()

    b4j_path = Path(args.b4j)
    result = audit_from_source(b4j_path) if b4j_path.is_file() else audit_from_corpus(Path(args.corpus))

    summary = {k: v for k, v in result.items() if k not in ("contentTraps", "structuralFalse", "sizeDefaults")}
    print(json.dumps(summary, indent=2))

    if args.out:
        Path(args.out).write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
