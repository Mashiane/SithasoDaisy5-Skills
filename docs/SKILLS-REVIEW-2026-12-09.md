# Skills Review — SithasoDaisy5-Skills

**Reviewed artifact:** `Mashiane/SithasoDaisy5-Skills` @ `fcb6284` ("Version 0.92"), branch `arena/295f0b93-sithasodaisy5-skills`
**Review date:** 2026-12-09
**Reviewer:** Arena.ai coding agent (structural/static review — see §1 for what that does and does not cover)
**Suite:** 9 skills · 246 Markdown files (2.58 MB) · 41 scripts · 162 registered framework modules (142 `SDUI5*` UI classes + 20 support modules)
**Verdict:** **SOUND FOUNDATION, NOT RELEASE-CLEAN.** The architecture, source-of-truth hierarchy and gate discipline are well above the norm for an agent skill suite. Four defects are deterministic and will fail your own gates today; three of them are one-line fixes. The larger opportunity is consolidation: the suite carries ~1.5 MB of design doctrine and 124 advisory findings that no automated check currently owns.

---

## 1. Scope, method and limits

**What was reviewed**

| Area | Method |
|---|---|
| All 9 `SKILL.md` files + `ENGINEERING-CONSTITUTION.md` | Full read |
| 246 Markdown files | Automated link/anchor, frontmatter, encoding, whitespace, line-length, citation and count-consistency audit |
| Manifests (`plugin.json`, `.claude-plugin/*.json`, `skills-registry.json`) | Parsed and cross-compared (versions, ids, dependencies, keyword routing) |
| Component corpus (163 docs, manifest, provenance, summary, index) | Cross-checked doc↔registry↔provenance↔summary |
| Gate tooling (41 scripts, 8 PowerShell gates, 2 Node capture scripts) | Read; parameters cross-checked against every documented invocation; Python compiled |
| `README.md`, `.github/copilot-instructions.md` | Read; portability/consistency review |

**What this review could not do (and did not claim)**

- **No gate was executed.** The PowerShell gates (`pre-scan`, `verify-conformance`, `check-contract`, `build-banano-app`, `capture-screens`, `check-delivery`, `run-pipeline`) need Windows PowerShell + B4J + JavaFX + a browser + a Laravel/Laragon web root. `pwsh` is not present in this environment, so G1–G8 were **NOT RUN**, per Art VIII/IX of your own constitution. Any statement below about gate behaviour is derived by reading the scripts and emulating their logic in Python — it is *reasoning*, not *evidence* (Art XII).
- **No framework checkout was available** (`C:\b4j\workspace\0SithasoDaisy5`). Component API facts were therefore checked for *internal* consistency against `component-provenance.json` (which carries source sha256 + member lists), not re-extracted from `.bas` source.
- **No rendered output.** Design-doctrine quality (typography pairings, dials, anti-slop rules) was assessed for structure and duplication, not for taste.
- **Reproducible findings.** Every mechanical finding in this report is reproducible with the audit script added in this branch: `python3 docs/skills-audit.py` (`--strict` exits non-zero on FAIL, `--json` for machine output). Run it before every release.

---

## 2. Executive summary

### 2.1 What is strong — keep and protect this

1. **A real authority hierarchy, applied.** Art I (framework source → registry → demos → manifest → specs → doctrine → AI reasoning) is not decoration: `component-provenance.json` pins a sha256 per module, and `check-contract.ps1` enforces a hard 1:1 between normalized `ModuleN=` entries and `components/*.md`. Most "AI skill packs" have no equivalent.
2. **Evidence-over-assertion is enforced structurally.** `.agent/DELIVERY.json` is written only by `run-pipeline.ps1`, read only by `check-delivery.ps1`, and bound to a source digest computed from manifest file hashes — so any post-run edit flips the verdict to `STALE`. That is the single best idea in the suite.
3. **Honest status vocabulary.** `PASS / FAIL / BLOCKED / NOT RUN / NOT APPLICABLE` with "neither skipped nor blocked counts as pass" is stated consistently across the constitution, the orchestrator and the gate-state machine — and the README's release section openly separates verified from unverified claims.
4. **Token discipline at the routing layer.** All nine `SKILL.md` files are 3–17.7 KB (0.75K–4.4K tokens), every skill is entry-point sized, and the 163 per-component docs are explicitly on-demand. This is the correct shape for progressive disclosure.
5. **Citation integrity is near-perfect.** 92/92 `NEG-*` and 12/12 `DI-*` citations resolve to definitions; 49/49 `RULE-*` IDs are defined in `rules-enforcer.md`. Only one stray rule ID exists (F-7).
6. **Zero broken relative links** across 454 checked links — including after the 0.91/0.92 doc restructure.

### 2.2 Finding counts

| Severity | Count | Meaning in this report |
|---|---:|---|
| **BLOCKER** | 4 | Will fail your own gates or ship a wrong API fact today |
| **HIGH** | 7 | Weakens correctness, onboarding or trust; fix before the next release |
| **MEDIUM** | 8 | Consolidation, portability and routing debt; plan into the roadmap |
| **LOW** | 9 | Polish |

Full inventory in §8. Warnings: 124 (auto-generated; 40 over-long prose lines, 20 external-tooling references, 17 unmentioned maintenance scripts, 12 whitespace, 11 routing mismatches, 11 prop extractions, 9 navigation gaps).

---

## 3. Blockers — fix before anything else

### B-1 · Orphan component doc breaks the 1:1 Skill Coverage Contract
`skills/sithasodaisy5/components/SDUI5Calendar.md` exists at top level but has **no registered module**: provenance lists 162 components, the registry has 162 entries, the doc set has 163. `check-contract.ps1` treats any `components/*.md` with no `ModuleN=` counterpart as an **extra** and exits 1; `verify-conformance.ps1` (`Skill Coverage Contract`) fails with it, which cascades to **G3, G4 and G8**. This is a regression of work you already did — README line 549 records that in 0.87 the unregistered `SDUI5Calendar` page *was removed* to restore the contract, and it has reappeared in 0.92.
Harm is not only gate-level: `daisyui-compatibility.md` (line 346) correctly says the component "is not registered… use `SDUI5FullCalendar`", while `component-default-setters.md` (line 381) still carries an `SDUI5Calendar` section. An agent that reads the second file can emit a class that does not exist in the `.b4xlib`.
**Fix:** delete `components/SDUI5Calendar.md` (its unregistered note is already preserved, and differently worded, under `components/_unused/`), then remove the stale section from `component-default-setters.md`. Re-run `component_summary.py --write` so `component-summary.json` drops the orphan entry.

### B-2 · `RULE-LANG-001` is cited but never defined
`.github/copilot-instructions.md` calls it **"RULE-LANG-001 (STRICT)"** — no-raw-HTML. `rules-enforcer.md` defines no such rule; the canonical no-HTML rule is **RULE-ANTI-001**. This is the single instruction Copilot sees on every request, and it cites an ID that does not exist in the rule corpus — exactly the "invented identifier" failure mode the suite exists to prevent.
**Fix:** replace with `RULE-ANTI-001` in `.github/copilot-instructions.md`, or add `RULE-LANG-001` as an alias heading in `rules-enforcer.md` if you want the friendlier name to be canonical.

### B-3 · Version drift inside `sd5-code-smells`
The `## 📝 Skill Metadata` block in `skills/sd5-code-smells/SKILL.md` declares `version: 0.90`; every manifest and `skills-registry.json` says `0.92`. An agent reading that block will report the wrong version, and any future consistency check keyed on in-file metadata will flag it.
**Fix:** align to `0.92` — or better, delete the block (§5, H-4) and keep one machine-readable source (`skills-registry.json`).

### B-4 · Self-contradictory component count in the main skill
`skills/sithasodaisy5/SKILL.md` says **"UI components: 142"** twice (lines 11, 167) and then **"covers the 140 registered `SDUI5*` UI classes"** (line 213). `component-provenance.json` says `ui-registered: 142`. The "Scope & Limits" paragraph is the one an agent reads to decide what is in scope, and it understates the catalogue by two components.
**Fix:** 142 in all four places (lines 11, 167, 193, 213). `README.md` is consistent at 142 and needs no change.

---

## 4. High-priority findings

### H-1 · The GitHub Copilot/Kiro entry point carries the highest-risk claims
`.github/copilot-instructions.md` is 92 lines — deliberately terse, which is right. But for Copilot users it is the *only* always-loaded context, and it currently: (a) cites the nonexistent rule ID (B-2); (b) restates `RULE-DEFAULTS-001` and `RULE-LAYOUT-005` instead of linking, so three rule sources can drift; (c) omits the lifecycle rule IDs (`RULE-LIFECYCLE-001/002`) and theme rule (`RULE-THEME-001`) that `pre-scan`/`verify-conformance` will fail on; and (d) tells the agent to copy `skills/` without pointing at `../sithasodaisy5/references/rules-enforcer.md` as the authority. Treat this file as a **product surface with its own gate**, not a summary.

### H-2 · Documented designer properties missing from the provenance extraction (11 components)
Docs list props that `component-provenance.json` does not contain: `SDUI5Progress` (`Value`, `MinValue`, `MaxValue`, `StepValue`), `SDUI5Text`/`SDUI5ListItem` (`Opacity`), `SDUI5TextBox` (`DPAltFormat`), `SDUI5NoUISlider` (`StartValues`), `SDUI5MultiSelect` (`MaxSelections`), `SDUI5OTP` (`MaxLen`), `SDUI5Rating` (`Count`), `SDUI5Phone` (`Artboard`), `SDUI5EmojiMart` (`Skin`), `SDUI5EvoCalendar` (`EventHeaderFormat`).
Either the extractor misses `CustProps`-only keys, or those props are aspirational. Both cases are dangerous: `SDUI5Progress.Value` is a headline API, and `SDUI5EvoCalendar` already has a documented trap (`NEG-088`, absent height setter). **Verify against `.bas` source** and either fix the extractor or remove the rows. This is the one finding that needs the framework checkout, not this repo.

### H-3 · Cited design docs are not reachable from the entry skill
Nine of 32 reference docs are never linked from `sithasodaisy5/SKILL.md`: `creative-director`, `daisyui-compatibility`, `designer-property-accessors` (56 KB), `intent-to-skill`, `negative-knowledge` (64 KB), `page-architectures` (26 KB), `sd5-primer`, `uses-assets-map`, `ux-master-doctrine` — plus `component-creation-patterns.md` at the skill root. Yet `sd5-visual-analysis`, `sd5-web-orchestrator/templates` and `maintenance-contract.md` all instruct the agent to "run `daisyui-compatibility.md` §0.1" or "pick `ARCH-N` from `page-architectures.md`". An agent entering through `sithasodaisy5` has no path to the file it is told to consult. Add a one-line "doctrine index" table in `SKILL.md` (§6.3) that names all 32 docs by purpose — no content duplication, just reachability.

### H-4 · Stale/dangling references to tooling that does not exist here
20 distinct paths are described as runnable but are absent from the repository: `tools/validate-skills.ps1`, `tools/check-constraints.ps1`, `tools/verify-dist.ps1`, `tools/validate-doc-structure.ps1`, `tools/audit_designer_properties.py`, `sync-skills-registry.py`, `refresh_registered_components.py`, `extract.py`, `gen_components.py`, `create-dist.ps1`, `run-harness.ps1`, `add_skill.ps1`, plus the `tools/`, `eval/`, `AIExamples/`, `dist/`, `audit/` directories. Git history shows these were **never committed** (single commit `fcb6284`), so a clone of this repo cannot reproduce any claim in the release-status table.
This is a trust problem: the README's "Release status" table asserts results from `tools/*` and `AIExamples/*` that a reader cannot verify. Either publish those trees, or mark each reference `(maintenance checkout only — not in this repository)` at the point of use. `sd5-code-smells/SKILL.md` is the worst case: its entire "Integration" section is a command that does not exist in the package.

### H-5 · The knowledge graph is not self-checking
You have exemplary *runtime* gates (G0–G8) and no *knowledge* gate. Consequences visible today: B-1 (orphan doc), B-3 (version drift), B-4 (count drift), H-2 (prop drift), H-3 (unreachable docs), F-5 (theme constant drift), plus 124 advisory findings that no script owns. Add `docs/skills-audit.py` to the release checklist as `-Strict` (exit 1 on FAIL) and to CI (§6.6).

### H-6 · Trigger routing has two sources of truth and two collisions
Frontmatter `triggers:` and registry `keywords:` are disjoint for all nine skills — the frontmatter lists only the "long tail", the registry lists the full set. `intent-to-skill.md` says resolution is "deterministic: keyword match against `skills-registry.json` keywords/triggers", so the frontmatter list is decorative at best and misleading at worst. Two substrings also collide: `refactor` (regression) vs `refactoring` (code-smells), and `gate` (verify) vs `release gate` (orchestrator).

### H-7 · `stage` vocabulary is used by four skills but defined by none
`sd5-visual-analysis` ("Stage 8 = orchestrator Stages 5–8"), `sd5-web-verify` ("Stage 5/6/8"), `screen-contract.template.md` (Stage 0–9 checklist), `ux-review.md` ("Stage 9"), `creative-director.md` ("Stage 3"), `app-scaffolds.md` ("Stage 1"), and `prompt-contracts.md` ("the 6-stage workflow") all reference a numbered pipeline that **no document defines**. The constitution and `gate-state-machine.md` use G0–G8. A reader cannot tell whether "Stage 7" is a gate, a step, or G7.

---

## 5. Skill-by-skill review

Sizes are `SKILL.md` characters; files = all files in the skill directory.

| Skill | Chars | Files | Auth. | Role | Assessment |
|---|---:|---:|---:|---|---|
| `sithasodaisy5` | 17,658 | 227 | 2 | Domain component library | **Strong core, one wrong count, poor doctrine reachability.** The mental model (skeleton contract, mount order, property-first law, asset rules) is precise and source-anchored. Needs: B-4 fix, doctrine index (H-3), `component-creation-patterns.md` linked, `sd5-primer.md` promoted (it is the best onboarding doc and is cited only from `app-scaffolds.md`). |
| `sd5-web-verify` | 12,374 | 51 | 4 | Gate scripts + evidence | **Best-documented skill in the suite.** Every script has purpose, parameters, exit codes. Watch items: it documents seven gates but 17 of 41 scripts are maintenance one-offs that `maintenance-contract.md` itself excludes from delivery; the documented invocation list is long enough that a `--help` index would help. |
| `sd5-visual-analysis` | 11,512 | 2 | 3 | Screenshot → code | **Excellent method** (function → structure → style, untrusted-reference rule, freeze-the-target, invalid-capture rule). Two gaps: no reference template lives *in* the skill (it borrows three from other skills), and it is the heaviest user of undefined "Stage N" language (H-7). |
| `sd5-application-planner` | 4,719 | 7 | 4 | Contracts | **Tight and well-scoped.** Correctly refuses to invent APIs/backends, keeps OPEN items open. Only weakness: no eval beyond a 14-line `planning-cases.md` (M-6). |
| `sd5-feature-engineer` | 5,170 | 3 | 4 | Vertical slices | **Good separation of concerns.** Step 5 (a–f) is a usable checklist. Two nits: 60 lines is thin for the most-often-executed skill, and it inherits the 11 prop-drift risks through its "provenance-confirmed" requirement. |
| `sd5-project-bootstrap` | 5,153 | 8 | 4 | Scaffold + wiring | **Practical, template-backed** (`.b4j`, `pgIndex`, `pgPage`, CRUD page). Its "Evidence rules" paragraph is a model of honest scoping ("state that the recommendation is source-backed but not demo-verified"). |
| `sd5-web-orchestrator` | 6,422 | 5 | 4 | G0–G8 sequencer | **Correctly thin** — it delegates everything and adds only sequencing + anti-rationalization table. The best anti-rationalization table in the suite. |
| `sd5-web-regression` | 3,005 | 4 | 4 | Impact analysis | **Leanest skill (751 tokens)** and reasonable. Under-specified relative to its blast radius: greenfield/no-baseline handling is one paragraph; no guidance on baselining an app whose gates are `NOT RUN`. |
| `sd5-code-smells` | 6,831 | 1 | 4 | Smell catalogue | **Weakest skill.** 100% of its automation lives in a script that is not in the repo (H-4); its metadata block is stale (B-3); its catalog is a generic web list with no SDUI5-specific examples, unlike every other skill. Either bring `tools/validate-skills.ps1` in, or convert this skill into a checklist of *this repo's* recurring smells (duplicated doctrine, stale generated tables, dual trigger sources) and detect them with the audit script. |

---

## 6. Recommendations

### 6.1 Immediate (this week — all are mechanical)

1. Delete the orphan component doc; re-generate summary and default-setters sections (B-1).
2. Fix `RULE-LANG-001` → `RULE-ANTI-001` in copilot instructions (B-2).
3. Align `sd5-code-smells` metadata version, or delete the block (B-3).
4. Correct 140 → 142 in `sithasodaisy5/SKILL.md` (B-4).
5. Fix the 5 broken `rules-enforcer.md` anchors by adding explicit `<a id="…">` tags above the renamed headings (F-1).
6. Remove `THEME_CARNIVAL` from `creative-director.md`; it is one of the two constants that `design-tokens.md` says were invented (F-5).
7. Delete the duplicate `3.` step and the duplicated Claude/Copilot rows in `README.md` setup tables (F-4).
8. Commit `docs/skills-audit.py` + a `docs/` note and run it as `--strict` before tagging (H-5).

### 6.2 Short term (next minor release — 0.93)

9. **Resolve the 11 property drifts against `.bas` source** and fix the extractor if it misses `CustProps`-only keys (H-2). Add a `--check` mode to `generate_provenance.py` that fails when a doc row has no provenance member — this converts the audit's E/prop check into a deterministic gate.
10. **One vocabulary.** Pick G0–G8 as the only pipeline numbering; add a 6-line mapping table at the top of `gate-state-machine.md` (`Stage 0 = G0`, `Stages 5–8 = G3–G5`, `Stage 9 = G6`) and replace "Stage N" everywhere else with gate IDs (H-7).
11. **One routing table.** Make `skills-registry.json` authoritative and generate the frontmatter `triggers:` from it (or make frontmatter the superset and generate the registry). Resolve the two substring collisions by preferring the longest match and documenting that rule in `intent-to-skill.md` (H-6).
12. **Doctrine index in `sithasodaisy5/SKILL.md`** listing all 32 reference docs + 4 root docs by purpose, marking the six "load before designing" ones (H-3).
13. **Mark repository-only tooling at the point of use** with a consistent badge, e.g. `` `tools/verify-dist.ps1` *(maintenance checkout)* `` and one "Not in this package" note per section, rather than relying on the single packaging note at line 364 (H-4).
14. **Treat `.github/copilot-instructions.md` as a gated artifact**: add the lifecycle/theme/asset rule IDs, replace duplicated rule prose with links, and add it to the audit (H-1).
15. **Add `evals/` to every skill**, starting with the two riskiest: `sd5-web-orchestrator` (should it refuse G8 without evidence?) and `sd5-feature-engineer` (does it stop on a stale spec?). Each needs 3–5 cases in the same format as `bootstrap-cases.md`, plus a negative case that asserts a refusal (M-6).

### 6.3 Structural (0.94+ — the real opportunity)

**Consolidate the design stack.** Eleven design doctrine docs total **151 KB (~38K tokens for a full read)**:

| Doc | Size | Overlap |
|---|---:|---|
| `design-craft-guide.md` | 32.6 KB | typography, surfaces, elevation, motion |
| `page-architectures.md` | 24.6 KB | ARCH-1..N archetypes (Bento, split hero, dash pro) |
| `design-tokens.md` | 17.9 KB | tokens + §1.1 channels + §6 themes + §14 tiers |
| `design-quality-playbook.md` | 15.1 KB | creative brief + scored quality bar |
| `prompt-contracts.md` | 11.0 KB | 10 design prompt contracts |
| `ux-master-doctrine.md` | 10.6 KB | quantitative laws + DoD |
| `creative-director.md` | 10.6 KB | direction questions + **theme table that contradicts RULE-THEME-001** |
| `anti-slop.md` | 7.6 KB | audit checklist (cap 3) |
| `design-intelligence.md` | 7.6 KB | DI-1..12 doctrine |
| `state-recipes.md` | 6.8 KB | 4-state recipes |
| `layout-mechanics.md` | 6.7 KB | 3 golden layout rules |

All eleven are legitimately useful; none is orphaned; none duplicates another's H2 headings verbatim. The problem is **load cost and authority ambiguity**: five of them claim to govern typography/elevation, and `creative-director.md` still tells agents to *pick a theme* while `design-tokens.md` §6 and RULE-THEME-001 forbid it. Proposed target shape:

- **`design-core.md`** (~12 KB): DI-1..12 + the 3 layout rules + density/dials. Always load.
- **`design-system.md`**: tokens, channels, type scale, surfaces, motion (merges `design-tokens` + the prescriptive half of `design-craft-guide`).
- **`design-archetypes.md`**: `page-architectures` + `creative-director` (with the theme table reduced to "the host supplies the theme; reference constants only").
- **`design-review.md`**: `design-quality-playbook` + `anti-slop` + `ux-master-doctrine` (this is the G6 bundle; load only for review).
- Keep `prompt-contracts.md`, `state-recipes.md`, `layout-mechanics.md` as-is; they are task-scoped, not doctrine.

That takes an always-on design read from ~38K tokens to ~12K and removes the last place where an agent is invited to call `SetTheme`.

**Expectation:** this is a documentation refactor of ~150 KB with cross-references from three other skills. Do it as its own release with the audit script as the safety net, not folded into a feature release.

### 6.4 Portability

The gate scripts hard-code Windows paths (`C:\b4j\workspace\0SithasoDaisy5` ×4 in `check-contract.ps1`, ×6 in `verify-conformance.ps1`, ×4 in `run-pipeline.ps1`) and four scripts shell out to `.exe` binaries. That is a legitimate design choice given the B4J toolchain — but say so explicitly in `README.md` ("G4–G8 require Windows + B4J + JavaFX + Laragon; G0/G3 work cross-platform") so a macOS/Linux user knows which gates they can run before reading 725 lines. `component-provenance.json` also embeds 162 absolute `C:\…\source-file` paths: harmless for freshness checks, but it fixes the file in one machine's layout. Consider normalizing to repo-relative paths plus a separate `framework-root` field.

### 6.5 Documentation conventions

- **Prose line length:** 40 files exceed 300 characters of prose (worst: `cheatsheet.md` 572, `patterns.md` 504, `SDUI5CheckBox.md` 627). The README claims "0 prose lines >300" (`validate-doc-structure.ps1`) — that script is not in the repo, so the claim is unverifiable here. Either restore the enforce, or adopt the audit script's `G/longline` check (40 files/97 lines) as the ratchet.
- **Trailing whitespace:** 220 lines across 12 files. Harmless, but if you add a `.gitattributes`/pre-commit hook it never returns.
- **Link style:** 454 relative links, 0 broken. Keep this discipline when restructuring; it is your best structural invariant.

### 6.6 CI

You have no `.github/workflows/`. Everything runs by hand on Windows. Add one GitHub Actions job that runs, on every push: JSON parse of all manifests, the audit script with `--strict`, `python -m py_compile` on all shipped Python, and a link/anchor check. That covers A, B, C, D, E, F, G above and makes B-1/B-2/B-3/B-4 impossible to re-introduce. Leave G1–G8 to the Windows machine and record their results as an artifact, not a commit.

---

## 7. Findings inventory

### Blockers

| # | Finding | Evidence |
|---|---|---|
| B-1 | Orphan `components/SDUI5Calendar.md` → `check-contract.ps1` extra → G3/G4/G8 fail | provenance 162 vs docs 163; `_unused/SDUI5Calendar.md` exists; README:549 records this was already removed once |
| B-2 | `RULE-LANG-001` cited, never defined | `.github/copilot-instructions.md:11`; rules-enforcer defines RULE-ANTI-001 |
| B-3 | `sd5-code-smells` inline version 0.90 ≠ 0.92 | `SKILL.md:142` vs all manifests |
| B-4 | "140 registered UI classes" contradicts 142 | `sithasodaisy5/SKILL.md:213` vs `:11`, `:167`, provenance `ui-registered` |

### High

| # | Finding |
|---|---|
| H-1 | Copilot entry point carries stale rule ID, duplicated rules, missing lifecycle/theme/asset rules |
| H-2 | 11 components document designer props absent from provenance (`SDUI5Progress` 4 props) — verify vs `.bas` |
| H-3 | 9 doctrine docs + `component-creation-patterns.md` unreachable from `sithasodaisy5/SKILL.md` |
| H-4 | 20 tooling paths / 5 directories cited as runnable but never committed |
| H-5 | No knowledge-level gate (no CI, no audit script) — runtime gates only |
| H-6 | Dual trigger sources (frontmatter vs registry) + 2 substring collisions |
| H-7 | "Stage N" vocabulary used by 4 skills, defined by none |

### Medium

| # | Finding |
|---|---|
| M-1 | 151 KB design doctrine across 11 docs; 5 claim authority over typography/elevation |
| M-2 | 40 files / 97 prose lines >300 chars; README claim to the contrary is unverifiable |
| M-3 | 17 of 41 `sd5-web-verify` scripts are maintenance one-offs that its own contract excludes from delivery — separate folders (`scripts/dev/`) would remove the ambiguity |
| M-4 | Windows-only toolchain and absolute paths not stated up front |
| M-5 | `component-provenance.json` embeds 162 machine-specific absolute paths |
| M-6 | Only 2 of 9 skills have `evals/`; no refusal cases |
| M-7 | `README.md` is 725 lines (77 table rows) mixing install, skills, layout, release status and a 15-release changelog — onboarding is buried; split setup into `INSTALL.md` and history into `CHANGELOG.md` |
| M-8 | `sd5-code-smells` is generic; no SDUI5-specific instances |

### Low

| # | Finding |
|---|---|
| L-1 | 5 broken heading anchors in `rules-enforcer.md` TOC |
| L-2 | `THEME_CARNIVAL` in `creative-director.md` (invented constant, flagged in `design-tokens.md`) |
| L-3 | Duplicate `3.` steps + duplicated Claude/Copilot rows in `README.md` setup |
| L-4 | `README.md` claims 31 reference docs / 162 component guides (actual 32 / 163) |
| L-5 | "6-stage workflow" referenced by two skills, defined by none |
| L-6 | `sd5-primer.md` (best onboarding doc) cited only from `app-scaffolds.md` |
| L-7 | 220 trailing-whitespace lines |
| L-8 | `.gitignore` absent (added in this branch) |
| L-9 | `references/` holds 36 files (32 `.md` + JSON/templates) — README describes only `.md` |

---

## 8. Suggested release sequence

| Release | Content | Exit criterion |
|---|---|---|
| **0.92.1 (patch)** | B-1…B-4, L-1, L-2, L-3, L-4, `.gitignore` | `check-contract.ps1` = 162↔162; `docs/skills-audit.py --strict` exits 0 |
| **0.93** | H-1…H-7, M-3, M-5, M-6 (orchestrator + feature-engineer evals), CI workflow | Audit clean; evals present for all `risk != safe` skills |
| **0.94** | Design-stack consolidation (§6.3), `INSTALL.md` split, portability statement | Always-on design read ≤ 15K tokens; no doc invites `SetTheme` |
| **1.0** | Publish `tools/` + `eval/` + `AIExamples/` (or delete their claims), so the release-status table is reproducible from a clone | A fresh clone can re-run every advertised check |

---

## 9. Assessment against the suite's own standards

Your constitution is unusually strict, so it is worth grading the suite against it rather than against generic skill advice.

| Article | Requirement | Status |
|---|---|---|
| I — Source hierarchy | Facts flow from source → registry → demos → manifest | **Met.** Provenance+sha256 and the 1:1 contract make it real. |
| II.2 — No unverified API | Every emitted member must exist in source | **At risk.** H-2 (11 prop rows), B-1 (a doc for a class that isn't in the `.b4xlib`). |
| II.10 — Deterministic evidence | Evidence from tooling, not agent claims | **Met for apps, not for the suite.** The suite's own docs have no gate (H-5). |
| IV — No contract, no gen | Contracts precede code | **Met.** |
| V — Traceability | REQ→…→TEST chains | **Met by design**; verification depends on the missing `validate-contracts.py` runs. |
| VI — Provenance | Per-component checksums and members | **Met** — with 11 documented exceptions. |
| VIII — Gates | G0–G8 with no relabeling | **Met in text**; G1–G8 `NOT RUN` in this environment (honestly reported). |
| IX — Verification discipline | Gaps become OPEN, never assumptions | **Met in prose**; the README's release section is a good model. |
| XI — Amendment | Changes need rationale | **Met in README changelog**; no ADRs for doc removals (e.g. the 0.87 `SDUI5Calendar` removal that regressed). |
| XII — Evidence over assertion | Delivery claims need artifacts | **Partially met**: README cites `AIExamples/*/DELIVERY.json` that are not in the repo. |

**Overall:** the app-engineering half of this suite is genuinely rigorous. The library-documentation half — 200+ generated docs, 150 KB of doctrine, two manifests — has no equivalent gate, which is why every deterministic defect found here is a *documentation consistency* defect, not a workflow defect.

---

## Appendix A — Reproducing this review

```bash
python3 docs/skills-audit.py            # human-readable findings
python3 docs/skills-audit.py --strict   # exit 1 if any FAIL
python3 docs/skills-audit.py --json     # machine-readable
```

Checks: manifests/versions/depends/keywords (A) · SKILL.md frontmatter (B) · links and anchors (C) · RULE/NEG/DI citation integrity (D) · docs↔registry↔provenance↔summary↔index (E) · version and count drift (F) · BOM/whitespace/line length (G) · unreachable docs and unmentioned scripts (H) · external tooling references (I).

Current result on `fcb6284`: **FAIL=4, WARN=124, INFO=7** (was FAIL=7 before two harness corrections for illustrative IDs and non-script files).

## Appendix B — Facts used in this report

- 246 tracked `.md` (2,576,686 chars).
- 163 `components/*.md`, 2 `components/_unused/*.md`, 32 `references/*.md`, 7 `chapters/*.md`.
- 162 registered modules: 142 `SDUI5*` UI + 20 support; 125 demo-backed, 17 documented-only.
- 49 `RULE-*` definitions, 92 `NEG-*`, 12 `DI-*` — all citations resolve except B-2.
- 454 relative links checked, 0 broken; 5 broken anchors (all in one TOC).
- 41 scripts in `sd5-web-verify/scripts` (8 `.ps1`, 25 `.py`, 2 `.js`, rest data/lib), 17 never mentioned in prose.
- 6,831 chars for the smallest skill requirement; all nine `SKILL.md` under 18 KB.
- Provenance generated 2026-11-10 18:55 UTC; framework project `C:\b4j\workspace\0SithasoDaisy5\SithasoDaisy5.b4j`.
