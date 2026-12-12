"""In-repo Lake executable; parent source and configuration stay untouched."""
from pathlib import Path
import subprocess
ROOT = Path(__file__).resolve().parents[2]
REPO = ROOT.parents[1]
EXE = REPO/'.lake/build/bin/quic-asm-streams-probe'

def compile_probe():
    subprocess.run(['lake', 'build', 'quic-asm-streams-probe'], cwd=REPO, check=True)
    return EXE

if __name__ == '__main__':
    print(compile_probe())
