export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
s=open('build.py',encoding='utf8').read()
s=s.replace("–\\u00a0'+ep[-1]","– '+ep[-1]")
s=s.replace("  # nudge callouts","""  if k=='b10':
    n=0
    for r in list(body.iter(VS+'rect')):
      if r.get('id') in('_x0000_s1407','_x0000_s1654','_x0000_s1677','_x0000_s1678') or re.search(r'z-index:25207(2960|1936)',r.get('style') or ''):
        q=r.getparent(); assert len(q)==1 and not T(r); q.getparent().remove(q); n+=1
    assert n==6,n
  # nudge callouts""",1)
open('build.py','w',encoding='utf8').write(s)
E
(for k in b10 b11; do python fin2.py $k > $k.log 2>&1 & done; wait); cat b10.log b11.log
python mask.py b10_n.pdf b11_n.pdf
for k in b10 b11; do python check.py $k & done; wait
python - <<'E'
import os,shutil
from build import F,CFG
for k in('b10','b11'):
  o=os.path.dirname(F[k])+'/'+CFG[k]['out']+' - CARTE FINALA'
  for e in('.docx','.pdf'): shutil.copy(k+'_n'+e,o+e)
from sheet import sheet
sheet('b10_n.pdf',[3,4,5,10,39,58],'m.png',6,62)
E
V='C:/Users/necul/AppData/Roaming/Claude/local-agent-mode-sessions/skills-plugin/e5595534-90fb-47c3-9d64-597adce18f16/0692de94-1bee-482a-9a2a-b9618d8b47f1/skills/docx/scripts/office/validate.py'
for k in b10 b11; do python "$V" ${k}_n.docx --original ${k}_orig.docx; done
