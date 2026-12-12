"""Recovery probes are library targets; artifacts stay under the ignored .build tree."""
import os
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REPO = ROOT.parents[1]
OUT = ROOT / 'Tests/Recovery/.build'


def run(command, *, env=None, binary=False, timeout=3600):
    result = subprocess.run(command, cwd=REPO, env=env, capture_output=True,
                            text=not binary, timeout=timeout)
    if result.returncode:
        raise RuntimeError(f'{command}:\n{result.stdout}\n{result.stderr}')
    return result.stdout


def build():
    print(run(['lake', '--no-cache', 'build', 'quic-asm-recovery-probe']), flush=True)
    return str(REPO/'.lake/build/bin/quic-asm-recovery-probe'), dict(os.environ)
