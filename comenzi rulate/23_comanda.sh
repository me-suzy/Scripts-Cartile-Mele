export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
s=open('tune2.py').read()
a=s.index("    mn={q"); b=s.index("    big=0")
s=s[:a]+"    U=dict(b20=310,b13=310,b10=345,b11=345)[k]\n"+s[b:]
s=s.replace("      if nk!='solo' and (not ok(nk): tg=med","XX").replace("tg=ty[nk]","tg=ty['solo'] if nk=='solo' else U if nk[0].isdigit() else 240")
import re
s=re.sub(r"\n +if nk!='solo' and \(?not ok\(nk\).*","",s)
s=s.replace(",'med',round(med)","").replace("gaps={q:v for q,v in gaps.items() if v>14}","gaps={q:v for q,v in gaps.items() if v>14}; T0=dict(_)")
open('tune3.py','w').write(s)
E
grep -n "tg" tune3.py
time (for k in b20 b10 b11 b13; do python tune3.py $k > $k.log 2>&1 & done; wait); cat b??.log
