"""Validate the source inventory, local package graph and theorem interfaces."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import tomllib
from lean_lex import spans, token_hash, self_test

if not __debug__:
    raise SystemExit("Run Python without optimization.")
ROOT = Path(__file__).resolve().parents[1]
def load(name):
    return json.loads((ROOT / name).read_text())

def validate():
    self_test()
    inventory = {}
    for line in (ROOT / "verification/files.sha256").read_text().splitlines():
        digest, name = line.split("  ", 1)
        path = ROOT / name
        assert path.resolve().is_relative_to(ROOT) and path.is_file() and not path.is_symlink(), name
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, name
        inventory[name] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob("*")
              if p.is_file() and not any(v in {".lake", ".git", "__pycache__"} for v in p.relative_to(ROOT).parts)}
    assert actual == set(inventory) | {"verification/files.sha256"}
    assert not (ROOT / ".github").exists()
    ledger = load("verification/lean-sources.json")
    for name, info in ledger.items():
        assert token_hash((ROOT / name).read_text()) == info["executable_token_sha256"], name
    holes = []
    for path in ROOT.rglob("*.lean"):
        if any(v in {".lake", ".git"} for v in path.relative_to(ROOT).parts):
            continue
        for kind, word in spans(path.read_text()):
            if kind == "identifier" and word in {"sorry", "admit", "axiom"}:
                holes.append((path.relative_to(ROOT).as_posix(), word))
    assert len(holes) == 8 and all(p == "comparators/Challenge.lean" and w == "sorry" for p, w in holes), holes
    public = {p["name"]: p for p in load("lake-manifest.json")["packages"] if p["type"] == "git"}
    configs = [ROOT / "lakefile.toml", *ROOT.glob("vendor/**/lakefile.toml")]
    module_roots = [ROOT]
    for path in configs:
        cfg = tomllib.loads(path.read_text())
        for lib in cfg.get("lean_lib", []):
            module_roots.append(path.parent / lib.get("srcDir", "."))
        for dep in cfg.get("require", []):
            if "path" in dep:
                target = (path.parent / dep["path"]).resolve()
                assert target.is_relative_to(ROOT) and (target / "lakefile.toml").is_file(), dep
            else:
                assert dep["name"] in public and dep["rev"] == public[dep["name"]]["rev"], dep
        lock = json.loads((path.parent / "lake-manifest.json").read_text())
        for dep in lock["packages"]:
            if dep["type"] == "path":
                target = (path.parent / dep["dir"]).resolve()
                assert target.is_relative_to(ROOT) and target.is_dir(), dep
            else:
                assert dep["url"].split("/")[3] in {"leanprover", "leanprover-community"}, dep
                assert dep["rev"] == public[dep["name"]]["rev"], dep
    # Check every local import from the lexical tokens, including multiline imports.
    external_prefixes = {"Mathlib", "Batteries", "Aesop", "Qq", "Lean", "Init", "Std", "Lake", "ImportGraph", "ProofWidgets", "Plausible", "LeanSearchClient"}
    imported = 0
    for name in ledger:
        ts = [(k, t) for k, t in spans((ROOT / name).read_text()) if k not in {"space", "comment"}]
        i = 0
        while i < len(ts):
            if ts[i][1] != "import":
                i += 1
                continue
            i += 1
            # Lean module identifiers are dot-delimited. Each import command can list modules.
            while i < len(ts) and ts[i][0] == "identifier":
                parts = [ts[i][1]]
                i += 1
                while i + 1 < len(ts) and ts[i][1] == "." and ts[i + 1][0] == "identifier":
                    parts.append(ts[i + 1][1]); i += 2
                mod = "/".join(parts) + ".lean"
                if parts[0] not in external_prefixes:
                    assert any((d / mod).is_file() for d in module_roots), (name, mod)
                    imported += 1
                # A command on the next line is not another imported module.
                if i < len(ts) and ts[i][1] in {"import", "end", "open", "namespace", "public", "noncomputable", "section", "set_option", "def", "theorem", "abbrev", "variable", "module"}:
                    break
    cfg = load("comparators/comparator.json")
    assert set(cfg["permitted_axioms"]) == {"propext", "Classical.choice", "Quot.sound"}
    assert not cfg.get("definition_names")
    nano = load("comparators/nanoda.json")
    assert nano.pop("external_kernels") == {"nanoda": ["nanoda_bin"]}
    assert nano == cfg
    challenge = (ROOT / "comparators/Challenge.lean").read_text()
    solution = (ROOT / "comparators/Solution.lean").read_text()
    for st in load("verification/statements.json")["statements"]:
        short = st["declaration"].split(".")[-1]
        for text in [challenge, solution]:
            start = re.search(r"(?m)^theorem " + short + r"\b", text).start()
            end = text.index(":= by", start) if text is challenge else text.index(":= ISDE.", start)
            assert token_hash(text[start:end].rstrip()) == st["signature_token_sha256"], short
    for path in ROOT.glob("*.md"):
        for target in re.findall(r"\]\(([^)]+)\)", path.read_text()):
            if re.match(r"^[a-z]+:", target) or target.startswith("#"):
                continue
            dest = target.split("#")[0]
            assert (path.parent / dest).is_file(), (path.name, target)
    print(f"PASS: {len(inventory)} files, {len(ledger)} preserved Lean source contracts.")
    print(f"PASS: local package paths, pinned public revisions and {imported} local imports.")
    print("PASS: eight comparator signatures, isolated challenge holes and documentation file links.")

def axiom_log(path):
    cfg = load("comparators/comparator.json")
    reports = dict(re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", Path(path).read_text(), re.S))
    assert set(cfg["theorem_names"]) <= reports.keys()
    for name in cfg["theorem_names"]:
        assert {s.strip() for s in reports[name].split(",") if s.strip()} <= set(cfg["permitted_axioms"]), name
    print("PASS: all configured transitive axiom reports.")
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--axiom-log")
    args = parser.parse_args()
    validate()
    if args.axiom_log:
        axiom_log(args.axiom_log)
