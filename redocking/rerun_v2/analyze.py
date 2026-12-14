import sys,glob,json,re,numpy as np
sys.path.insert(0,'.')
import importlib.util
spec=importlib.util.spec_from_file_location('an','analyze_helpers.py'); an=importlib.util.module_from_spec(spec); spec.loader.exec_module(an)
res={}
for rec,reffn in [('2VBC','adp_ref_2VBC.pdb'),('2JLS','ADP_native.pdb')]:
    ref=[a for a in an.ref_atoms(reffn) if a[1]!='H']
    for box in ('whole','site'):
        rows=[]
        for fn in sorted(glob.glob('out/ADP_%s_%s_s*.pdbqt'%(rec,box))):
            ms=an.models(fn); rm=[an.rmsd(ref,an.heavy(m)) for m in ms]
            k=int(np.argmin(rm))
            rows.append(dict(seed=int(re.search(r'_s(\d+)',fn).group(1)),top_score=ms[0]['score'],top_rmsd=rm[0],best_rmsd=rm[k],best_mode=k+1,best_score=ms[k]['score'],n=len(ref)))
        res['%s_%s'%(rec,box)]=rows
json.dump(res,open('redock_results.json','w'),indent=1)
for k,v in res.items():
    print(k)
    for r in v: print('  seed %(seed)d top %(top_score).2f rmsd %(top_rmsd).2f | best-of-9 %(best_rmsd).2f (mode %(best_mode)d, %(best_score).2f) n=%(n)d'%r)
