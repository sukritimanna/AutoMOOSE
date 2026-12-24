"""f1 Architect (v1.1): natural-language request -> validated simulation plan.

The language model proposes; deterministic code decides. ``plan(prompt)``
returns one of three results:

    status = "plan"         physics, parameters, per-parameter provenance
    status = "clarify"      questions for the user (information is missing)
    status = "unsupported"  the requested physics has no ready plugin

Validation of the model's reply (all code, no model):
  1. parse the JSON reply;
  2. the physics must be a registered plugin with status "ready";
  3. every parameter must be declared in the plugin's PARAM_SPEC (anything
     else is locked: solver numerics, time stepping, adaptivity, outputs) and
     pass its type, enum and bound checks;
  4. a parameter marked provenance "user" must actually appear in the request
     (numbers are matched in the prompt text), and material parameters
     (settable = "user_only") may only be set from the user's own values;
  5. required information: the objective's needs (a temperature for kinetics,
     >= 3 temperatures for an activation energy) and a supported material;
  6. the pre-run plausibility gate (schema bounds + plugin physics checks).
On a validation error the model gets the error list and ONE repair round;
if the repaired reply still fails, the result is "clarify".
"""
from __future__ import annotations

import json
import re
from typing import Any, Dict, List, Optional

from automoose import plugin_registry as registry
from automoose.schema import check_value, coerce, describe

MAX_REPAIRS = 1
MIN_T_FOR_ACTIVATION_ENERGY = 3

OUTPUT_CONTRACT = """Reply with ONE JSON object and nothing else:
{"status": "plan" | "clarify" | "unsupported",
 "physics": <plugin id or null>,
 "material": <material named or implied by the request, or null>,
 "objective": <one of the plugin's objectives, or null>,
 "params": {<parameter>: <value>, ...},
 "provenance": {<parameter>: "user" | "inferred", ...},
 "rationale": {<inferred parameter>: <one line>, ...},
 "sweep": null | {"param": <sweepable parameter>, "values": [<v1>, <v2>, ...]},
 "questions": [<question for the user>, ...],
 "assumptions": [<assumption made>, ...]}
Rules:
- Set only parameters listed for the chosen plugin. Never set solver, time-step,
  adaptivity or output settings; to change numerics, choose a "preset".
- "user" provenance only for values the user actually wrote; everything you
  choose yourself is "inferred" and needs a one-line rationale.
- Material parameters ("only if the user states a value") are set only from the
  user's own numbers; otherwise leave them out (validated defaults are used).
- If essential information is missing (e.g. no temperature for a kinetics
  objective, or a material without validated parameters), use status "clarify"
  and ask. If no plugin covers the physics, use status "unsupported".
- Parameters you leave out keep the plugin default."""


def system_prompt() -> str:
    """Generated from the registry: ready plugins, their settable parameters,
    materials, objectives and presets. Reproduced verbatim in SI S1.1."""
    parts = ["You are the Architect of AutoMOOSE, which runs MOOSE phase-field "
             "simulations from validated physics plugins. Turn the user's request "
             "into a simulation plan for one plugin.\n"]
    ready, others = [], []
    for pid, p in sorted(registry.all_plugins().items()):
        (ready if p.get("status") == "ready" and p.get("param_spec") else others).append((pid, p))
    for pid, p in ready:
        presets = [n for n in p.get("presets", {}) if not registry.gate(pid, {"preset": n})["errors"]]
        if "preset" in (p.get("param_spec") or {}):   # offer only presets that pass the gate
            p = {**p, "param_spec": {**p["param_spec"],
                                     "preset": {**p["param_spec"]["preset"], "enum": presets}}}
        parts.append(f"Plugin \"{pid}\" ({p.get('description', '')}).\n"
                     f"  Materials with validated parameters: {', '.join(p.get('materials', []))}.\n"
                     f"  Objectives: {', '.join(p.get('objectives', []))}.\n"
                     f"  Sweepable: {', '.join(x for x in p.get('sweepable', []) if x in (p.get('param_spec') or {}))}.\n"
                     f"  Presets: {', '.join(presets)}.\n"
                     f"  Parameters:\n{describe(p)}\n")
    if others:
        parts.append("Not supported (no ready plugin): "
                     + ", ".join(f"{pid} ({p.get('label', pid)})" for pid, p in others) + ".\n")
    parts.append(OUTPUT_CONTRACT)
    return "\n".join(parts)


# ── parsing helpers ─────────────────────────────────────────────────────────
def parse_reply(text: str) -> Dict[str, Any]:
    """Extract the JSON object from the model's reply (tolerates code fences)."""
    t = (text or "").strip()
    t = re.sub(r"^```(?:json)?\s*|\s*```$", "", t)
    start, end = t.find("{"), t.rfind("}")
    if start < 0 or end <= start:
        raise ValueError("reply contains no JSON object")
    return json.loads(t[start:end + 1])


_NUM = re.compile(r"(?<![\w.])[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?")
_TIMES10 = re.compile(r"(\d+\.?\d*)\s*(?:x|×|\*)\s*10\^?\s*\(?([-+−]?\d+)\)?")


def numbers_in(prompt: str) -> List[float]:
    txt = prompt.replace("−", "-").replace(",", "")
    nums = [float(m) for m in _NUM.findall(txt)]
    nums += [float(a) * 10 ** int(b.replace("−", "-")) for a, b in _TIMES10.findall(prompt)]
    return nums


def _value_in_prompt(value: Any, prompt: str, nums: List[float]) -> bool:
    if isinstance(value, bool):
        return True
    if isinstance(value, (int, float)):
        return any(abs(n - value) <= 1e-9 * max(1.0, abs(value)) for n in nums)
    if isinstance(value, str):
        return value.lower() in prompt.lower()
    return False


# ── validation ──────────────────────────────────────────────────────────────
def validate(reply: Dict[str, Any], prompt: str) -> Dict[str, Any]:
    """Deterministic validation of a parsed reply. Returns a result dict with
    status plan / clarify / unsupported, or status "invalid" with errors (which
    triggers the repair round)."""
    errors: List[str] = []
    status = reply.get("status")
    questions = list(reply.get("questions") or [])
    base = {"physics": reply.get("physics"), "questions": questions,
            "assumptions": list(reply.get("assumptions") or []),
            "material": reply.get("material"), "objective": reply.get("objective")}

    if status not in ("plan", "clarify", "unsupported"):
        return {**base, "status": "invalid", "errors": [f"status {status!r} is not plan/clarify/unsupported"]}

    pid = reply.get("physics")
    plugin = registry.get(pid) if pid else None
    if status == "unsupported" or (pid and (plugin is None or plugin.get("status") != "ready")):
        ready = [k for k, p in registry.all_plugins().items() if p.get("status") == "ready"]
        return {**base, "status": "unsupported", "available": ready,
                "message": f"No ready plugin for this request. Available: {', '.join(ready)}."}
    if status == "clarify":
        if not questions:
            return {**base, "status": "invalid", "errors": ["status clarify needs at least one question"]}
        return {**base, "status": "clarify"}
    if plugin is None:
        return {**base, "status": "invalid", "errors": ["status plan needs a physics plugin id"]}

    spec = plugin.get("param_spec") or {}
    params_in = dict(reply.get("params") or {})
    prov_in = dict(reply.get("provenance") or {})
    nums = numbers_in(prompt)
    params, prov = {}, {}
    for name, value in params_in.items():
        if name not in spec:
            errors.append(f"{name} is locked or unknown for {pid}; it cannot be set "
                          f"(choose a preset to change numerics)")
            continue
        s = spec[name]
        e = check_value(name, s, value)
        if e:
            errors += e
            continue
        source = prov_in.get(name, "inferred")
        if source not in ("user", "inferred"):
            errors.append(f"provenance of {name} must be 'user' or 'inferred'")
            continue
        if source == "user" and not _value_in_prompt(value, prompt, nums):
            errors.append(f"{name} = {value!r} is marked 'user' but does not appear in the request")
            continue
        if s.get("settable") == "user_only" and source != "user":
            errors.append(f"{name} is a material parameter: set it only from a value the user states")
            continue
        params[name] = coerce(s, value)
        prov[name] = source

    sweep = reply.get("sweep")
    if sweep:
        sp = sweep.get("param")
        vals = sweep.get("values") or []
        if sp not in plugin.get("sweepable", []) or sp not in spec:
            errors.append(f"sweep parameter {sp!r} is not sweepable for {pid}")
        elif len(vals) < 2:
            errors.append("a sweep needs at least two values")
        else:
            for v in vals:
                errors += check_value(f"sweep {sp}", spec[sp], v)
            if spec[sp].get("settable") == "user_only" and not all(_value_in_prompt(v, prompt, nums) for v in vals):
                errors.append(f"sweep values of material parameter {sp} must come from the request")
            sweep = {"param": sp, "values": [coerce(spec[sp], v) for v in vals],
                     "provenance": "user" if all(_value_in_prompt(v, prompt, nums) for v in vals) else "inferred"}

    # objective and required information
    objective = reply.get("objective")
    objs = plugin.get("objectives", [])
    if objective is not None and objs and objective not in objs:
        errors.append(f"objective {objective!r} is not one of {objs}")
    if not errors and pid == "grain_growth":
        temps_user = prov.get("T") == "user" or (sweep and sweep["param"] == "T" and
                                                 any(_value_in_prompt(v, prompt, nums) for v in sweep["values"]))
        if objective in ("rate_constant", "activation_energy") and not temps_user:
            return {**base, "status": "clarify",
                    "questions": questions or ["At which temperature(s) should the kinetics be computed?"]}
        if objective == "activation_energy":
            n_t = len(sweep["values"]) if sweep and sweep["param"] == "T" else 0
            if n_t < MIN_T_FOR_ACTIVATION_ENERGY:
                return {**base, "status": "clarify",
                        "questions": questions or [f"An activation energy needs at least "
                                                   f"{MIN_T_FOR_ACTIVATION_ENERGY} temperatures. Which range?"]}
    mats = plugin.get("materials", [])
    material = reply.get("material")
    user_material = [n for n, s in spec.items() if s.get("settable") == "user_only" and prov.get(n) == "user"]
    if not errors and mats and material and not any(m.lower() in str(material).lower() for m in mats):
        needed = [n for n, s in spec.items() if s.get("settable") == "user_only"]
        if set(needed) - set(user_material):
            return {**base, "status": "clarify",
                    "questions": questions or [f"Validated parameters exist only for {', '.join(mats)}. "
                                               f"Give {', '.join(needed)} for {material}, or use {mats[0]}."]}

    # pre-run plausibility gate on every configuration of the plan
    if not errors:
        configs = [params] if not sweep else [{**params, sweep["param"]: v} for v in sweep["values"]]
        gate_w: List[str] = []
        for c in configs:
            g = registry.gate(pid, c)
            errors += g["errors"]
            gate_w += g["warnings"]
    if errors:
        return {**base, "status": "invalid", "errors": sorted(set(errors))}

    defaults = {n: "default" for n in spec if n not in prov and n != "preset"}
    return {**base, "status": "plan", "params": params, "sweep": sweep or None,
            "provenance": {**defaults, **prov},
            "rationale": {k: v for k, v in (reply.get("rationale") or {}).items() if prov.get(k) == "inferred"},
            "warnings": sorted(set(gate_w))}


# ── the planner ─────────────────────────────────────────────────────────────
def plan(prompt: str, client=None) -> Dict[str, Any]:
    """Run the Architect on a request. ``client`` defaults to the configured
    provider-agnostic LLM client (``automoose.llm.get_client``)."""
    if client is None:
        from automoose.llm import get_client
        client = get_client()
    system = system_prompt()
    messages = [{"role": "user", "content": prompt}]
    attempts = []
    for attempt in range(MAX_REPAIRS + 1):
        text = client.complete(system=system, messages=messages, max_tokens=900)
        try:
            reply = parse_reply(text)
            result = validate(reply, prompt)
        except (ValueError, json.JSONDecodeError) as e:
            result = {"status": "invalid", "errors": [f"reply is not valid JSON: {e}"]}
        attempts.append({"reply": text, "status": result["status"], "errors": result.get("errors", [])})
        if result["status"] != "invalid":
            result["repairs"] = attempt
            result["attempts"] = attempts
            return result
        messages = messages + [
            {"role": "assistant", "content": text},
            {"role": "user", "content": "Your plan failed validation:\n- " + "\n- ".join(result["errors"])
             + "\nReturn a corrected JSON object, or status \"clarify\" with a question."}]
    return {"status": "clarify", "physics": None,
            "questions": ["The request could not be turned into a valid plan. Please state the physics, "
                          "material and the quantities you need (e.g. temperature, number of grains)."],
            "errors": attempts[-1]["errors"], "repairs": MAX_REPAIRS, "attempts": attempts}
