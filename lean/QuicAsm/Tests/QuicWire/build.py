"""In-repo Lake executable; artifacts stay under the ignored build/ tree."""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]
REPO = ROOT.parents[1]


def compile_probe():
    subprocess.run(['lake', 'build', 'quic-asm-quic-wire-probe'], cwd=REPO, check=True)
    return REPO/'.lake/build/bin/quic-asm-quic-wire-probe'
