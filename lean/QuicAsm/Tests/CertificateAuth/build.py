"""In-repo ignored Lake executable; root Lake configuration remains frozen."""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]
REPO = ROOT.parents[1]
EXE = REPO/'.lake/build/bin/quic-asm-certificate-auth-probe'


def compile_probe():
    subprocess.run(['lake', 'build', 'quic-asm-certificate-auth-probe'], cwd=REPO, check=True)
    return EXE


if __name__ == '__main__':
    print(compile_probe())
