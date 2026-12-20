export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import os,shutil,fitz,docx,hashlib,subprocess,sys
from build import F,CFG
from sheet import sheet
V=r'C:\Users\necul\AppData\Roaming\Claude\local-agent-mode-sessions\skills-plugin\e5595534-90fb-47c3-9d64-597adce18f16\0692de94-1bee-482a-9a2a-b9618d8b47f1\skills\docx\scripts\office\validate.py'
h=lambda f:hashlib.md5(open(f,'rb').read()).hexdigest()
for k,c in CFG.items():
  o=os.path.dirname(F[k])+'/'+c['out']+' - CARTE FINALA'
  for e in('.docx','.pdf'):
    assert not os.path.exists(o+e),o; shutil.copy(k+'_n'+e,o+e)
  r=subprocess.run([sys.executable,V,o+'.docx','--original',F[k]],capture_output=True,text=True,encoding='utf8')
  print(o,fitz.open(o+'.pdf').page_count,os.path.getsize(o+'.docx')//1024,'KB','original neatins',h(F[k])==h(k+'_orig.docx'),'\n  ',(r.stdout+r.stderr)[-500:])
P=fitz.open('b10_n.pdf'); L=[i for i in range(6,P.page_count) if P[i].get_images() and any(w in ' '.join(P[i].get_text().split()) for w in('A fi un bun lider','Diferența dintre învingători','Performerii de vârf au o','Expuneți-vă ideile'))]
sheet('b10_n.pdf',L[:5]+[3],'s10b.png',6,60)
E
