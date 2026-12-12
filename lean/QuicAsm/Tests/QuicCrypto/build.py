"""Native compiled Lean model/spec; all generated files in ignored build/quic."""
import os
from pathlib import Path
import subprocess

ROOT=Path(__file__).resolve().parents[2]
REPO=ROOT.parents[1]
OUT=ROOT/'build/quic'

def run(command, *, env=None, binary=False, timeout=3600):
    result=subprocess.run(command,cwd=REPO,env=env,check=False,capture_output=True,
                          text=not binary,timeout=timeout)
    if result.returncode: raise RuntimeError(f'{command}:\n{result.stdout}\n{result.stderr}')
    return result.stdout

def build():
    print(run(['lake','--no-cache','build','quic-asm-quic-crypto-probe']),flush=True)
    return str(REPO/'.lake/build/bin/quic-asm-quic-crypto-probe'),dict(os.environ)
