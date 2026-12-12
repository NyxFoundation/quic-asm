"""Lake owns native compilation of the actual Lean instruction model and Specs."""
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[4]
OUT = ROOT / 'lean/QuicAsm/Tests/Tls/.build'



def run(command, *, env=None, binary=False, timeout=3600):
    result = subprocess.run(command, cwd=ROOT, env=env, check=False,
                            capture_output=True, text=not binary, timeout=timeout)
    if result.returncode:
        raise RuntimeError(f'{command}:\n{result.stdout}\n{result.stderr}')
    return result.stdout


def build():
    run(['lake', 'build', 'quic-asm-tls-probe'])
    return str(ROOT/'.lake/build/bin/quic-asm-tls-probe'), dict(os.environ)
