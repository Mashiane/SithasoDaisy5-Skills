#!/usr/bin/env python3
"""Generate per-class API corpus files (component-api/events/properties.json)
from the registered modules in SithasoDaisy5.b4j.
"""
from __future__ import annotations

import argparse
import json
import re
from datetime import datetime, timezone
from pathlib import Path

RE_MODULE = re.compile(r"^Module\d+=(.+)$")
RE_EVENT = re.compile(r"^\s*#Event:\s*([A-Za-z_]\w*)\s*(?:\((.*)\))?\s*$")
RE_DP = re.compile(r"^\s*#DesignerProperty:\s*(.+)$")
RE_METHOD = re.compile(
    r"^\s*(?:Public\s+)?Sub\s+([A-Za-z_]\w*)\s*(?:\(([^)]*)\))?\s*(?:As\s+([\w.\[\]]+))?\s*$",
    re.I,
)
RE_FIELD = re.compile(
    r"^\s*Public\s+(?:const\s+)?([A-Za-z_]\w*)\s+As\s+([\w.\[\]]+)(?:\s*=.*)?$",
    re.I,
)
RE_TYPE = re.compile(r"^\s*Type\s+([A-Za-z_]\w*)\s*\((.*)\)\s*$", re.I)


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
    return mod_paths


def extract_module(src: Path) -> tuple[list[dict], list[dict], dict]:
    text = src.read_text(encoding="utf-8-sig", errors="replace")
    methods, events, designer, fields, types = [], [], [], [], []
    in_globals = False
    for line in text.splitlines():
        em = RE_EVENT.match(line)
        if em:
            params = em.group(2).strip() if em.group(2) else ""
            sig = f"{em.group(1)}({params})" if params else em.group(1)
            events.append({"signature": sig})
            continue
        dm = RE_DP.match(line)
        if dm:
            km = re.search(r"\bKey:\s*([^,\r\n]+)", dm.group(1))
            tm = re.search(r"\bFieldType:\s*([^,\r\n]+)", dm.group(1))
            if km:
                designer.append(
                    {"key": km.group(1).strip(), "type": tm.group(1).strip() if tm else ""}
                )
            continue
        tm = RE_TYPE.match(line)
        if tm:
            tfields = []
            for part in tm.group(2).split(","):
                pm = re.match(r"\s*([A-Za-z_]\w*)\s+As\s+([\w.\[\]]+)", part)
                if pm:
                    tfields.append({"name": pm.group(1), "type": pm.group(2)})
            types.append({"name": tm.group(1), "fields": tfields})
            continue
        code = line.split("'")[0].rstrip()
        st = code.strip()
        if re.match(r"^(?:Private\s+|Public\s+)?Sub\s+(?:Class|Process)_Globals\b", st, re.I):
            in_globals = True
            continue
        if in_globals and re.match(r"^End\s+Sub\b", st, re.I):
            in_globals = False
            continue
        if re.match(r"^\s*Private\s+Sub\b", code, re.I):
            continue
        mm = RE_METHOD.match(code)
        if mm and mm.group(1).lower() not in ("class_globals", "process_globals"):
            sig = mm.group(1)
            if mm.group(2) and mm.group(2).strip():
                sig += f"({mm.group(2).strip()})"
            if mm.group(3):
                sig += f" As {mm.group(3).strip()}"
            methods.append({"signature": sig})
            continue
        if in_globals:
            fm = RE_FIELD.match(code)
            if fm:
                fields.append({"name": fm.group(1), "type": fm.group(2)})
    return methods, events, {"designer": designer, "fields": fields, "types": types}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument(
        "--framework-project",
        type=Path,
        default=Path(r"C:\b4j\workspace\0SithasoDaisy5\SithasoDaisy5.b4j"),
    )
    ap.add_argument(
        "--out-dir",
        type=Path,
        default=Path(__file__).resolve().parents[1] / "skills/sithasodaisy5/references",
    )
    args = ap.parse_args()

    mod_paths = resolve_registered_modules(args.framework_project)
    missing = [k for k, v in mod_paths.items() if not v.is_file()]
    if missing:
        raise SystemExit(f"Missing registered source files: {missing}")

    stamp = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
    api_comps, evt_comps, prop_comps = {}, {}, {}
    for name in sorted(mod_paths):
        m, e, p = extract_module(mod_paths[name])
        api_comps[name] = m
        evt_comps[name] = e
        prop_comps[name] = p

    args.out_dir.mkdir(parents=True, exist_ok=True)
    for fname, payload in (
        ("component-api.json", {"generated": stamp, "components": api_comps}),
        ("component-events.json", {"generated": stamp, "components": evt_comps}),
        ("component-properties.json", {"generated": stamp, "components": prop_comps}),
    ):
        (args.out_dir / fname).write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")

    print(
        f"Generated {len(api_comps)} modules -> {args.out_dir} "
        f"({sum(len(v) for v in api_comps.values())} methods, "
        f"{sum(len(v) for v in evt_comps.values())} events, "
        f"{sum(len(v['designer']) for v in prop_comps.values())} designer props)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
