"""In-repo Lake build of the chain probe; artifacts only under ignored build/."""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]
REPO = ROOT.parents[1]
EXE = REPO/'.lake/build/bin/quic-asm-pipeline-probe'


def compile_probe():
    result = subprocess.run(["lake", "build", "quic-asm-pipeline-probe"], cwd=REPO,
                            capture_output=True, text=True, timeout=1800)
    if result.returncode:
        raise RuntimeError(f"lake build failed:\n{result.stdout}\n{result.stderr}")
    return EXE
