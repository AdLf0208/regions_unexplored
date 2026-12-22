#!/usr/bin/env python3
"""Blockstate-vs-block-declaration state audit for ports/regions_unexplored.

A carried blockstate names the states its model variants apply to. A
declaration gives the block a vanilla template (and, where the template lacks
them, its own `state_properties`). When the two disagree, the state the block
really has matches no variant and the renderer draws nothing - the frames of
run 50542340010 showed exactly that for `salmonberry_bush` (blockstate
`age=0..3`, the `minecraft:poppy` template has no `age`, no bush drawn).

This tool reads the prepared 26.3 tables (`facts.json`: every state of every
block), every declaration and every blockstate, and reports:

* `missing-property <p>` - the blockstate names a property the block lacks;
* `unknown-value <p>=<v>` - the block has the property but not that value;
* `unmatched-default <state>` - the block's default state matches no variant,
  so nothing renders for it.

`KNOWN_GAPS` is the recorded list of blocks that still have one of these
problems, grouped by cause. The check is exact in both directions: an
unlisted block with a problem fails, and a listed block that is clean now
fails too (the entry must be removed), so the list can only shrink.

    python3 tools/audit_states.py            # the audit (exit 1 on problems)
    python3 tools/audit_states.py --list     # the known gaps, grouped
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path

MOD = "regions_unexplored"
DEFAULT_RESOURCES = Path(
    os.environ.get("HORIZON_RES", "/home/adlf/Desktop/horizon/.local/horizon-client/26.3")
)

# Blocks whose blockstate names a state the declared template does not have.
# Recorded, not ignored: the audit fails on anything not in this table and on
# any entry that no longer fails, so fixing a block removes its line.
#
# Empty since 2026-12-20: the 57 gaps recorded by the first run
# (`half-missing` 51, `half-conflict` 4, `age-conflict` 1, `facing-conflict` 1)
# are fixed - the 55 two-block plants are on the double-plant template, the
# fruiting leaves declare `age` and the crystal uses a six-way template - and
# the served blockstate of every one of the 844 blocks now fits its
# declaration. A new gap fails the audit until it is fixed, never listed here.
KNOWN_GAPS: dict[str, str] = {}


def read(path: Path):
    return json.loads(path.read_text())


def template_properties(facts: dict, template: str) -> dict[str, set[str]]:
    """Every property (and value) any state of `template` has."""
    index = facts["defaults"].get(template)
    if index is None:
        return {}
    props: dict[str, set[str]] = {}
    for row in facts["states"]:
        if row[0] != template:
            continue
        for key, value in (row[4].get("properties") or {}).items():
            props.setdefault(key, set()).add(str(value))
    return props


def default_properties(facts: dict, template: str) -> dict[str, str]:
    index = facts["defaults"].get(template)
    if index is None:
        return {}
    row = facts["states"][index]
    return {k: str(v) for k, v in (row[4].get("properties") or {}).items()}


def declared_properties(facts: dict, decl: dict) -> dict[str, set[str]]:
    """The template's properties plus the declaration's own `state_properties`."""
    props = {k: set(v) for k, v in template_properties(facts, decl["template"]).items()}
    for name, spec in (decl.get("state_properties") or {}).items():
        values = spec.get("values")
        if values is None and spec.get("type") == "boolean":
            values = ["true", "false"]
        props.setdefault(name, set()).update(str(v) for v in values or [])
    return props


def declared_default(facts: dict, decl: dict) -> dict[str, str]:
    state = default_properties(facts, decl["template"])
    for name, value in (decl.get("default_state") or {}).items():
        state[name] = str(value)
    return state


def parse_key(key: str) -> dict[str, tuple[set[str], bool]]:
    """`facing=north|south,half=lower` -> {facing: ({north, south}, False), ...}.

    A value may be negated (`!true`), as multipart conditions allow.
    """
    out: dict[str, tuple[set[str], bool]] = {}
    for piece in key.split(","):
        if not piece:
            continue
        if "=" not in piece:
            out[piece] = (set(), False)
            continue
        name, value = piece.split("=", 1)
        values = value.split("|")
        negated = all(v.startswith("!") for v in values)
        out[name] = ({v.lstrip("!") for v in values}, negated)
    return out


def expand_when(when) -> list[dict[str, tuple[set[str], bool]]]:
    """Every alternative of a multipart `when` clause as one condition."""
    if not when:
        return [{}]
    if isinstance(when, str):
        return [parse_key(when)]
    if not isinstance(when, dict):
        return [{}]
    if "OR" in when or "AND" in when:
        if "OR" in when:
            out: list[dict[str, tuple[set[str], bool]]] = []
            for alternative in when["OR"]:
                out.extend(expand_when(alternative))
            return out
        merged: dict[str, tuple[set[str], bool]] = {}
        for part in when["AND"]:
            for condition in expand_when(part):
                merged.update(condition)
        return [merged]
    conditions: dict[str, tuple[set[str], bool]] = {}
    for name, value in when.items():
        values = value if isinstance(value, list) else [value]
        flat: list[str] = []
        for v in values:
            flat.extend(str(v).split("|"))
        negated = bool(flat) and all(v.startswith("!") for v in flat)
        conditions[name] = ({v.lstrip("!") for v in flat}, negated)
    return [conditions]


def blockstate_conditions(blockstate: dict) -> list[dict[str, tuple[set[str], bool]]]:
    """Every condition a blockstate's variants and multipart parts name."""
    out: list[dict[str, tuple[set[str], bool]]] = []
    for key in blockstate.get("variants", {}):
        out.append(parse_key(key))
    for part in blockstate.get("multipart", []):
        out.extend(expand_when(part.get("when")))
    return out


def matches(condition: dict[str, tuple[set[str], bool]], state: dict[str, str]) -> bool:
    for name, (values, negated) in condition.items():
        if name not in state:
            return False
        if negated:
            if state[name] in values:
                return False
        elif state[name] not in values:
            return False
    return True


def audit_block(
    name: str, decl: dict, blockstate: dict, facts: dict
) -> list[str]:
    """The problems of one block, as `kind detail` strings (empty when clean)."""
    problems: list[str] = []
    props = declared_properties(facts, decl)
    default = declared_default(facts, decl)
    conditions = blockstate_conditions(blockstate)
    missing: set[str] = set()
    unknown: set[str] = set()
    for condition in conditions:
        for prop, (values, negated) in condition.items():
            if prop not in props:
                missing.add(prop)
                continue
            if not negated:
                for value in values:
                    if value not in props[prop]:
                        unknown.add(f"{prop}={value}")
    for prop in sorted(missing):
        problems.append(f"missing-property {prop}")
    for value in sorted(unknown):
        problems.append(f"unknown-value {value}")
    if not any(matches(condition, default) for condition in conditions):
        state = ",".join(f"{k}={v}" for k, v in sorted(default.items())) or "<stateless>"
        problems.append(f"unmatched-default {state}")
    return problems


def check_tree(content: Path, prepared: Path) -> list[str]:
    """Every unlisted problem, and every listed block that is clean now."""
    facts = read(prepared / "facts.json")
    declarations = {
        p.stem: read(p)
        for p in (content / f"data/{MOD}/horizon/block").glob("*.json")
    }
    problems: list[str] = []
    for name in sorted(declarations):
        blockstate_path = content / f"assets/{MOD}/blockstates/{name}.json"
        if not blockstate_path.exists():
            problems.append(f"{name}: blockstate missing")
            continue
        found = audit_block(
            name, declarations[name], read(blockstate_path), facts
        )
        if found and name not in KNOWN_GAPS:
            problems.extend(f"{name}: {p}" for p in found)
        elif not found and name in KNOWN_GAPS:
            problems.append(
                f"{name}: listed as a known gap ({KNOWN_GAPS[name]}) but clean now; "
                "remove it from KNOWN_GAPS"
            )
    return problems


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--content", type=Path,
                        default=Path(__file__).resolve().parent.parent / "content" / "carry")
    parser.add_argument("--resources", type=Path, default=DEFAULT_RESOURCES)
    parser.add_argument("--list", action="store_true", help="print the known gaps and exit")
    args = parser.parse_args()
    if args.list:
        groups: dict[str, list[str]] = {}
        for name, group in KNOWN_GAPS.items():
            groups.setdefault(group, []).append(name)
        for group in sorted(groups):
            print(f"{group} ({len(groups[group])}): {' '.join(sorted(groups[group]))}")
        return 0
    problems = check_tree(args.content, args.resources)
    if problems:
        for problem in problems:
            print(f"FAIL: {problem}")
        print(f"FAIL: {len(problems)} state problem(s); "
              f"{len(KNOWN_GAPS)} block(s) recorded as known gaps")
        return 1
    print(f"OK: every blockstate fits its block's declared states "
          f"({len(KNOWN_GAPS)} recorded known gaps)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
