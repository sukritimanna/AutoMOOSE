"""Single-call baseline, second revision (Referee 6, Comment 4).
Same prompt and system message as ablation_w5.py; 8 core tasks x 3 repeats; 16000 max output tokens; default sampling.
Run 24 Dec 2026. Keys are read from files given by ANTHROPIC_KEY_FILE / OPENAI_KEY_FILE and sent only to their own provider."""
import os, json, urllib.request, urllib.parse
RAW_PROMPT=("Write a complete MOOSE finite-element input file for a 2D polycrystalline "
 "grain-growth phase-field simulation using the phase_field module's GBEvolution "
 "model with a PolycrystalVoronoi initial condition. Parameters: {n} initial grains, "
 "temperature {T} K, a periodic square domain, and adaptive time stepping. The input "
 "must be directly runnable by a MOOSE phase_field executable. Output ONLY the input "
 "file text, no commentary, no markdown fences.")
SYSTEM="You are an expert MOOSE phase-field engineer."
CORE8=[("C1",450,20),("C2",475,20),("C3",500,50),("C4",525,50),("C5",550,50),("C6",500,100),("C7",450,100),("C8",525,100)]
MODELS=[("opus55","anthropic","claude-opus-5-5"),("sonnet55","anthropic","claude-sonnet-5-5"),
        ("gpt55","openai","gpt-5.5-2026-04-23"),("gpt54","openai","gpt-5.4-2026-03-05")]
class _NoRedir(urllib.request.HTTPRedirectHandler):
    def redirect_request(self,*a,**k): return None
_op=urllib.request.build_opener(_NoRedir)
def call(prov,model,prompt):
    host={"anthropic":"api.anthropic.com","openai":"api.openai.com"}[prov]
    h={"content-type":"application/json"}
    if prov=="anthropic":
        h["x-api-key"]=open(os.environ["ANTHROPIC_KEY_FILE"]).read().strip(); h["anthropic-version"]="2023-06-01"
        body={"model":model,"max_tokens":16000,"system":SYSTEM,"messages":[{"role":"user","content":prompt}]}; path="/v1/messages"
    else:
        h["Authorization"]="Bearer "+open(os.environ["OPENAI_KEY_FILE"]).read().strip()
        body={"model":model,"max_completion_tokens":16000,"messages":[{"role":"system","content":SYSTEM},{"role":"user","content":prompt}]}; path="/v1/chat/completions"
    req=urllib.request.Request(f"https://{host}{path}",data=json.dumps(body).encode(),headers=h,method="POST")
    with _op.open(req,timeout=900) as r: d=json.loads(r.read().decode())
    return "".join(b.get("text","") for b in d["content"] if b.get("type")=="text") if prov=="anthropic" else d["choices"][0]["message"]["content"]
def strip(t):
    if "```" in t:
        t=max(t.split("```"),key=len)
        if t.lstrip().lower().startswith(("moose","ini","text")): t=t.split("\n",1)[1] if "\n" in t else t
    return t
if __name__=="__main__":
    os.makedirs("inputs",exist_ok=True)
    for name,prov,model in MODELS:
        for rep in range(3):
            for tid,T,n in CORE8:
                open(f"inputs/{name}_{tid}_r{rep}.i","w").write(strip(call(prov,model,RAW_PROMPT.format(n=n,T=T))))
