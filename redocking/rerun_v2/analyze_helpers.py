import numpy as np, glob, re, json, itertools
from rdkit import Chem
from rdkit.Chem import rdMolAlign
def models(fn):
    out=[];cur=None
    for l in open(fn):
        if l.startswith('MODEL'): cur={'score':None,'atoms':[]}
        elif l.startswith('REMARK VINA RESULT'): cur['score']=float(l.split()[3])
        elif l.startswith(('ATOM','HETATM')) and cur is not None:
            t=l[77:79].strip(); el={'OA':'O','NA':'N','SA':'S','A':'C','HD':'H','NS':'N','Cl':'Cl','Br':'Br','F':'F','Mg':'Mg','Zn':'Zn'}.get(t,t)
            cur['atoms'].append((l[12:16].strip(),el,float(l[30:38]),float(l[38:46]),float(l[46:54])))
        elif l.startswith('ENDMDL'): out.append(cur)
    return out
def heavy(m): return [a for a in m['atoms'] if a[1]!='H']
def rdmol(atoms):
    pdb=''.join('HETATM%5d %-4s LIG A   1    %8.3f%8.3f%8.3f  1.00  0.00          %2s\n'%(i+1,a[0],a[2],a[3],a[4],a[1]) for i,a in enumerate(atoms))
    m=Chem.MolFromPDBBlock(pdb,proximityBonding=True,sanitize=False); m.UpdatePropertyCache(strict=False); Chem.GetSymmSSSR(m); return m
def ref_atoms(fn):
    return [(l[12:16].strip(),l[76:78].strip(),float(l[30:38]),float(l[38:46]),float(l[46:54])) for l in open(fn) if l.startswith('HETATM')]
def rmsd(ref,pose):
    r,p=rdmol(ref),rdmol(heavy({'atoms':pose}))
    return rdMolAlign.CalcRMS(p,r)
if __name__=='__main__':
    res={}
    for rec,reffn in [('2VBC','/home/claude/adp_ref_2VBC.pdb'),('2JLS','ADP_native.pdb')]:
        ref=ref_atoms(reffn); ref=[a for a in ref if a[1]!='H']
        rows=[]
        for fn in sorted(glob.glob('out/ADP_%s_s*.pdbqt'%rec)):
            ms=models(fn); rm=[rmsd(ref,heavy(m)) for m in ms]
            rows.append((fn.split('_s')[-1][0],ms[0]['score'],rm[0],min(rm),int(np.argmin(rm))+1,[m['score'] for m in ms][int(np.argmin(rm))]))
        res[rec]=rows
        print('\nADP redock into',rec,'(seed, top score, RMSD of top pose, lowest RMSD of 9 poses, its mode, its score)')
        for r in rows: print('  seed %s  %.3f  %.3f  %.3f  (mode %d, %.3f)'%r)
