"""Software provenance for run records (Digital Discovery round 2, R5.2 / R7.7).

Every run's metadata gains a ``software`` block recording the exact software
stack that produced it, so a run can be reproduced on another machine or
checked against a different MOOSE version:

    automoose  : git commit (and dirty flag) of this checkout, if available
    python     : interpreter version and platform
    packages   : installed versions of AutoMOOSE's direct Python dependencies
    moose      : executable path, raw ``--version`` output, and git commits of
                 MOOSE / libMesh / PETSc found under $MOOSE_DIR (if set)
    env        : PETSC_DIR / PETSC_ARCH / MOOSE_DIR as seen by the server

Every probe is best-effort and time-limited; a failed probe records ``None``
rather than raising, so provenance capture can never block a run.
"""
from __future__ import annotations

import os
import platform
import subprocess
import sys
from functools import lru_cache
from importlib import metadata as _md
from pathlib import Path

DIRECT_DEPS = ("anthropic", "openai", "fastapi", "starlette", "uvicorn",
               "pydantic", "httpx", "mcp")


def _run(cmd: list[str], cwd: str | None = None, timeout: int = 30) -> str | None:
    try:
        r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True,
                           timeout=timeout)
        out = (r.stdout or "") + (r.stderr or "")
        return out.strip() or None
    except Exception:
        return None


def _git(path: Path) -> dict | None:
    if not (path / ".git").exists():
        return None
    return {
        "commit": _run(["git", "rev-parse", "HEAD"], cwd=str(path)),
        "describe": _run(["git", "describe", "--always", "--dirty", "--tags"],
                         cwd=str(path)),
    }


def _pkg_versions() -> dict:
    out = {}
    for name in DIRECT_DEPS:
        try:
            out[name] = _md.version(name)
        except _md.PackageNotFoundError:
            out[name] = None
    return out


@lru_cache(maxsize=8)
def _moose_info(moose_exec: str) -> dict:
    info: dict = {"exec": moose_exec, "version_output": None}
    if moose_exec and Path(moose_exec).exists():
        info["version_output"] = _run([moose_exec, "--version"])
    moose_dir = os.environ.get("MOOSE_DIR")
    if moose_dir:
        md = Path(moose_dir)
        info["moose_git"] = _git(md)
        info["libmesh_git"] = _git(md / "libmesh")
        info["petsc_git"] = _git(md / "petsc")
    return info


@lru_cache(maxsize=1)
def _static_info() -> dict:
    repo_root = Path(__file__).resolve().parent.parent
    return {
        "automoose": _git(repo_root),
        "python": {"version": sys.version.split()[0],
                   "platform": platform.platform()},
        "packages": _pkg_versions(),
    }


def software_provenance(moose_exec: str) -> dict:
    """Return the ``software`` block for a run's metadata (cached per executable)."""
    d = dict(_static_info())
    d["moose"] = _moose_info(moose_exec or "")
    d["env"] = {k: os.environ.get(k) for k in ("MOOSE_DIR", "PETSC_DIR", "PETSC_ARCH")}
    return d
