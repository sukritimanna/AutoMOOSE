"""Typed parameter schema and the pre-run plausibility gate (v1.1).

Each ready plugin declares ``PARAM_SPEC``: for every parameter the Architect
may touch, its type, unit, allowed values or bounds, and who may set it.

    settable = "yes"        the Architect may set it from the request, or infer it
    settable = "user_only"  only a value the user stated (material parameters);
                            otherwise the validated plugin default stays

Every parameter NOT in ``PARAM_SPEC`` is *locked*: solver numerics, tolerances,
time-step control, adaptivity and outputs stay at the validated plugin defaults
and are never exposed to the language model. Instead of raw numerics the
Architect may pick one of the plugin's validated ``presets``.

The same schema drives the pre-run gate (``gate``), which runs on every path
(UI, REST, MCP, orchestrator) before an input is generated or a run starts:
bounds on every declared parameter plus the plugin's own physical checks
(``plausibility(params)``: interface resolution, grain size, composition, ...).
No language model is involved in the gate.
"""
from __future__ import annotations

from typing import Any, Dict, List, Tuple

_TYPES = {"int": int, "float": (int, float), "str": str, "bool": bool}


def check_value(name: str, spec: dict, value: Any) -> List[str]:
    """Type, enum and bound checks for one value. Returns a list of errors."""
    errs: List[str] = []
    t = spec.get("type", "float")
    if t == "int" and isinstance(value, float) and float(value).is_integer():
        value = int(value)
    if isinstance(value, bool) and t != "bool":
        return [f"{name}: expected {t}, got a boolean"]
    if not isinstance(value, _TYPES[t]):
        return [f"{name}: expected {t}, got {type(value).__name__} ({value!r})"]
    if "enum" in spec and value not in spec["enum"]:
        return [f"{name}: {value!r} is not one of {spec['enum']}"]
    unit = f" {spec['unit']}" if spec.get("unit") else ""
    if "min" in spec and value < spec["min"]:
        errs.append(f"{name} = {value}{unit} is below the admissible minimum {spec['min']}{unit}")
    if "max" in spec and value > spec["max"]:
        errs.append(f"{name} = {value}{unit} is above the admissible maximum {spec['max']}{unit}")
    return errs


def coerce(spec: dict, value: Any) -> Any:
    """Return value in the declared type (ints given as 2.0 become 2)."""
    if spec.get("type") == "int" and isinstance(value, float) and value.is_integer():
        return int(value)
    if spec.get("type") == "float" and isinstance(value, int) and not isinstance(value, bool):
        return float(value)
    return value


def gate(plugin: dict, params: dict) -> Dict[str, List[str]]:
    """Pre-run plausibility gate.

    ``params`` are the request's parameters (plugin defaults are filled in
    here). Returns ``{"errors": [...], "warnings": [...]}``; a run must not
    start while ``errors`` is non-empty.
    """
    spec = plugin.get("param_spec") or {}
    full = {**plugin.get("params", {}), **(params or {})}
    errors: List[str] = []
    warnings: List[str] = []
    for name, s in spec.items():
        if name in full and name != "preset":
            errors += check_value(name, s, full[name])
    fn = getattr(plugin.get("_module"), "plausibility", None)
    if fn is not None and not errors:
        e, w = fn(full)
        errors += e
        warnings += w
    return {"errors": errors, "warnings": warnings}


def apply_preset(plugin: dict, params: dict) -> Tuple[dict, List[str]]:
    """Expand ``params['preset']`` into the preset's validated settings.
    Explicit parameters in ``params`` override the preset's."""
    p = dict(params or {})
    name = p.pop("preset", None)
    if name is None:
        return p, []
    presets = plugin.get("presets", {})
    if name not in presets:
        return p, [f"preset {name!r} is not one of {sorted(presets)}"]
    return {**presets[name], **p}, []


def describe(plugin: dict) -> str:
    """Human-readable schema for the Architect's system prompt."""
    lines = []
    for name, s in (plugin.get("param_spec") or {}).items():
        rng = ""
        if "enum" in s:
            rng = "one of " + ", ".join(repr(v) for v in s["enum"])
        elif "min" in s or "max" in s:
            rng = f"{s.get('min', '-inf')} to {s.get('max', 'inf')}"
        who = "only if the user states a value" if s.get("settable") == "user_only" else "settable"
        unit = f" [{s['unit']}]" if s.get("unit") else ""
        default = plugin.get("params", {}).get(name, "-")
        lines.append(f"  - {name} ({s.get('type', 'float')}{unit}; {rng}; {who}; "
                     f"default {default!r}): {s.get('doc', '')}")
    return "\n".join(lines)
