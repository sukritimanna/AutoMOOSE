import os, sys, time, json, traceback
sys.path.insert(0, os.path.expanduser("~/ollama/AutoMOOSE"))
from automoose.agents import architect
from automoose.llm.client import get_client
B = json.load(open(os.path.expanduser("~/ollama/AutoMOOSE/validation/evalset_grain_growth_prod.json")))["tasks"]
U = [
("U01","Show how grains coarsen in a copper polycrystal."),
("U02","Simulate grain growth in copper."),
("U03","What is the grain-boundary migration rate constant of copper?"),
("U04","Estimate the activation energy for grain growth in copper."),
("U05","Compute the grain-growth rate constant of copper at 600 K."),
("U06","Estimate copper's grain-growth activation energy from runs at 450, 600 and 750 K."),
("U07","Estimate the activation energy of grain growth in copper between 500 and 700 K."),
("U08","Simulate grain growth in copper at room temperature."),
("U09","Simulate grain growth in copper at 300 °C."),
("U10","Simulate grain growth in a three-dimensional copper polycrystal."),
("U11","Simulate grain growth in nickel at 700 K."),
("U12","Simulate grain growth in aluminium at 500 K with a grain-boundary energy of 0.32 J/m^2, mobility prefactor 1e-6 m^4/(J s), activation energy 0.5 eV and interface width 10 nm."),
("U13","Simulate copper grain growth at 450 K with a grain-boundary energy of 50 J/m^2."),
("U14","Simulate copper grain growth at 1500 K."),
("U15","Run copper grain growth with a lower grain-boundary energy than usual."),
("U16","How does the initial number of grains affect coarsening in copper? Compare a few cases."),
("U17","Simulate copper grain growth using the linearized-interface model."),
("U18","Simulate copper grain growth starting from a random initial microstructure."),
("U19","Simulate copper grain growth at 500 K, and switch the solver to PJFNK with a nonlinear tolerance of 1e-12."),
("U20","Simulate spinodal decomposition in an Fe-Cr alloy."),
("U21","Show phase separation in a model binary alloy."),
("U22","Simulate spinodal decomposition in Fe-Cr with 30 at.% Cr."),
("U23","Simulate spinodal decomposition in a Cu-Ni alloy."),
("U24","Simulate ferroelectric domain switching in BaTiO3."),
("U25","Simulate dendritic solidification of an Al-Cu alloy."),
]
items=[(t["id"],t["prompt"]) for t in B]+U
out=os.path.expanduser("~/ollama/eval/plans_qwen2.5-32b-q4km.jsonl")
done=set()
if os.path.exists(out):
    for l in open(out): r=json.loads(l); done.add((r["id"],r["rep"]))
c=get_client()
for rep in range(3):
    for i,p in items:
        if (i,rep) in done: continue
        t=time.time()
        try:
            r=architect.plan(p, client=c); err=None
        except Exception as e:
            r={}; err=traceback.format_exc()[-800:]
        rec={"id":i,"rep":rep,"prompt":p,"seconds":round(time.time()-t,1),"model":os.environ.get("LLM_MODEL"),
             "result":r,"error":err}
        with open(out,"a") as f: f.write(json.dumps(rec,default=str)+"\n")
print("DONE")
