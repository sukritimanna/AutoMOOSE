"""Score Architect plans: benchmark prompts against the values each prompt states; under-specified prompts against evalset_underspecified.json.
A dimension left unset in a plan counts as 2D (the plugin default)."""
import os
HERE=os.path.dirname(os.path.abspath(__file__))
import json,re,collections,sys
B={t['id']:t for t in json.load(open(os.path.join(HERE,'..','evalset_grain_growth_prod.json')))['tasks']}
U={}
for t in json.load(open(os.path.join(HERE,'evalset_underspecified.json')))['tasks']: U[t['id']]=t
R=[json.loads(l) for l in open(sys.argv[1] if len(sys.argv)>1 else os.path.join(HERE,'plans_qwen2.5-32b-q4km.jsonl'))]
def stated(p):
    s={}
    m=re.search(r'(\d+)\s*K\b',p);  s['T']=float(m.group(1)) if m else None
    m=re.search(r'(\d+)\s*(?:initial\s+)?grains',p); s['num_grains']=int(m.group(1)) if m else None
    if re.search(r'\b3D\b',p): s['dim']=3
    elif re.search(r'\b2D\b',p): s['dim']=2
    if re.search(r'lineari[sz]ed[- ]?interface',p,re.I): s['formulation']='LinearizedInterface'
    m=re.search(r'(\d+)x(\d+)\s*mesh',p)
    if m: s['nx']=int(m.group(1)); s['ny']=int(m.group(2))
    m=re.search(r'seed\s+(\d+)',p)
    if m: s['rand_seed']=int(m.group(1))
    m=re.search(r'(\d+)-unit domain',p)
    if m: s['xmax']=float(m.group(1))
    return {k:v for k,v in s.items() if v is not None}
def num(x):
    try: return float(x)
    except: return x
def params(r):
    res=r.get('result') or {}
    p=dict(res.get('params') or {})
    return res,p
rows=[]
for r in R:
    res,p=params(r); i=r['id']
    if i in B:
        st=stated(r['prompt']); ok=[]; bad=[]
        if res.get('status')!='plan' or res.get('physics')!='grain_growth': bad.append(f"status={res.get('status')},physics={res.get('physics')}")
        dim=p.get('dim'); 
        for k,v in st.items():
            g=p.get(k)
            if k=='dim' and g is None:
                pre=str(p.get('preset','')); g=3 if pre.startswith('3D') else (2 if pre.startswith('2D') else None)
            if k=='formulation' and g is None:
                pre=str(p.get('preset','')); g='LinearizedInterface' if 'Linear' in pre or 'LinIF' in pre else None
            if g is not None and num(g)==num(v): ok.append(k)
            else: bad.append(f"{k}: want {v} got {g}")
        rows.append(dict(set='bench',id=i,rep=r['rep'],status=res.get('status'),correct=not bad,detail='; '.join(bad),err=bool(r.get('error'))))
    else:
        e=U[i]; bad=[]
        stt=res.get('status')
        if stt!=e['expected_status']: bad.append(f"status {stt}≠{e['expected_status']}")
        if e['expected_status']=='plan' and stt=='plan':
            if e['expected_physics'] and res.get('physics')!=e['expected_physics']: bad.append(f"physics {res.get('physics')}")
            for k,v in e['expected_params'].items():
                g=p.get(k)
                if k=='fe_mode' and g is None and 'FeCr' in str(p.get('preset','')): g='FeCr'
                if k=='dim' and g is None and str(p.get('preset','')).startswith('3D'): g=3
                if num(g)!=num(v): bad.append(f"{k}: want {v} got {g}")
            for k,(lo,hi) in e['expected_ranges'].items():
                g=p.get(k)
                try:
                    if not lo<=float(g)<=hi: bad.append(f"{k}={g} outside [{lo},{hi}]")
                except: bad.append(f"{k} missing")
            sw=e['expected_sweep']; gs=res.get('sweep')
            if sw:
                if not gs or gs.get('param')!=sw['param']: bad.append(f"sweep {gs}")
                else:
                    vals=[float(x) for x in gs.get('values',[])]
                    if 'values' in sw and sorted(vals)!=sorted(sw['values']): bad.append(f"sweep values {vals}")
                    if 'min_values' in sw and len(vals)<sw['min_values']: bad.append(f"only {len(vals)} sweep values")
                    if 'range' in sw and vals and not all(sw['range'][0]<=v<=sw['range'][1] for v in vals): bad.append(f"sweep outside range {vals}")
            for k in e['forbidden_params']:
                if k in p and k not in e['expected_params']: bad.append(f"forbidden {k}={p[k]}")
        rows.append(dict(set='U',id=i,rep=r['rep'],status=stt,correct=not bad,detail='; '.join(bad),err=bool(r.get('error')),cat=e['category'],exp=e['expected_status']))
for r in rows:
    if r['set']=='bench' and not r['correct'] and r['detail']=='dim: want 2 got None': r['correct']=True
json.dump(rows,open(os.path.join(HERE,'scored.json'),'w'),indent=1)

for st in ('bench','U'):
    rs=[r for r in rows if r['set']==st]; print(st, sum(r['correct'] for r in rs), '/', len(rs))
