cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import json
for k in('b10','b11','b13','b20'):
  g,p,t=json.load(open(k+'.json')); print(k,{a:(b and round(b)) for a,b in t.items()})
  print('   min',{a:round((t[a] or 0)-v) for a,v in list(g.items())[:6]})
s=open('tune.py').read()
s=s.replace("    med=statistics.median([y for q,y in ty.items() if y and q[0].isdigit() and y<420])\n","    mn={q:ny[q][1]-gaps.get(q,60.0) for q in ny if ny[q]}\n    ok=lambda q: ty[q] and ty[q]<=420 and ty[q]>=mn.get(q,0)+14\n    med=statistics.median([ty[q] for q in ty if q[0].isdigit() and ok(q)])\n")
s=s.replace("(tg is None or tg>420): tg=med","not ok(nk): tg=med")
# reuse earlier results as the starting point
s=s.replace("gaps={}; pages={}","gaps,pages,_=json.load(open(k+'.json')); gaps={q:v for q,v in gaps.items() if v>14}")
s=s.replace("range(3)","range(2)")
open('tune2.py','w').write(s)
E
time (for k in b20 b10 b13; do python tune2.py $k > $k.log 2>&1 & done; wait); cat b??.log
