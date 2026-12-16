"""Run the finite checks, replay both Lean supplements and reject two mutations.

Python 3.9+ with Lean 4.22.0 available as 'lean' or via --lean PATH.
No downloads. The original source files are never modified.
"""
import argparse
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
CASES = (
    ("FourSquares", 14, "(t^2-64)", "(t^2-63)", "theorem normalization"),
    ("ThreeCubes", 15, "t^2+3", "t^2-3", "theorem chordH"),
)
SUPPORTED = {"propext", "Classical.choice", "Quot.sound"}


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


def replay(executable, source):
    return subprocess.run(
        [executable, "-j1", "--stdin"], input=source, cwd=HERE, text=True,
        encoding="utf-8", capture_output=True, timeout=300
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean", help="Path to a Lean 4.22.0 executable")
    lean = parser.parse_args().lean
    if lean != "lean":
        lean = str(Path(lean).resolve(strict=True))
    subprocess.run([sys.executable, "-I", "-B", str(HERE / "check.py")], check=True)
    version = subprocess.check_output([lean, "--version"], cwd=HERE, encoding="utf-8")
    print(version.strip(), flush=True)
    require(re.search(r"\bversion 4\.22\.0\b", version), "Use Lean 4.22.0 for this replay.")
    for name, count, original, replacement, boundary in CASES:
        source = (HERE / (name + ".lean")).read_text(encoding="utf-8")
        require(not re.search(r"\b(sorry|axiom|admit|unsafe|import|native_decide|extern)\b", source),
                "Unexpected declaration in " + name)
        result = replay(lean, source)
        require(not result.returncode and not result.stderr and "warning:" not in result.stdout,
                result.stdout + result.stderr)
        expected = ["Coordinates." + name + "." + t
                    for t in re.findall(r"^theorem (\w+)", source, re.M)]
        reports = re.findall(
            r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])$",
            result.stdout, re.M)
        require(len(expected) == count and expected == [key for key, _ in reports],
                "Missing or unexpected theorem reports in " + name)
        for key, deps in reports:
            require(not deps or set(deps.split(", ")) <= SUPPORTED, "Unexpected axioms in " + key)
        fragment, sep, _ = source.partition(boundary)
        require(sep and original in fragment, "Mutation target missing in " + name)
        bad = replay(lean, fragment.replace(original, replacement))
        require(bad.returncode != 0 and "error:" in bad.stdout and "timeout" not in bad.stdout,
                "Negative control failed for " + name)
        print(f"{name}: {count} lemmas checked, mutation {replacement} rejected.", flush=True)
    print("Supporting checks passed. The full mathematical arguments are in the note.")


if __name__ == "__main__":
    main()
