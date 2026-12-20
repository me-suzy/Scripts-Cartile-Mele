export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import docx,re
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
P={'b20':'AM_','b10':'MG_','b11':'PC_','b13':'LP_'}
def T(e): return ''.join((a.text or '') if a.tag==qn('w:t') else ' ' if a.tag in(qn('w:tab'),qn('w:br')) and a.getparent().tag==qn('w:r') else '' for a in e.iter())
for k in ('b10','b11','b13'):
  ch=list(docx.Document(F[k]).element.body)
  print('####',k)
  for i,e in enumerate(ch):
    bm=[b.get(qn('w:name')) for b in e.iter(qn('w:bookmarkStart'))]
    if not any(b.startswith(P[k]) for b in bm): 
      if bm: print('  other bm',i,bm)
      continue
    out=[];g=0
    for j in range(i,min(i+24,len(ch))):
      x=T(ch[j]).strip(); pic=[c.tag.split('}')[1]+(c.get('type') or '')[-3:] for p in ch[j].iter(qn('w:pict')) for c in p if c.tag.split('}')[1]!='shapetype']; fn=ch[j].find('.//'+qn('w:footnoteReference')) is not None
      if x or pic or fn or ch[j].tag!=qn('w:p'): out.append((j-i,x[:200 if k!='b13' else 50],pic,'FN' if fn else '')) ; g=0
      if len(x)>110 and j>i+9: break
    print(i,bm,*out, sep='\n   ' if k!='b13' else ' ')
E
python - <<'E'
import glob
from PIL import Image,ImageChops
import os
B='E:/Carte/BB/++++carti scrise de bebe/'
S=Image.new('RGB',(1800,900),'gray')
for n,k in enumerate(('20','10','11','13')):
  im=Image.open(glob.glob(B+k+' - */*Custom 4*.png')[0]).convert('RGB')
  im=im.crop((0,1780,2750,4333)).rotate(90,expand=True); print(k,im.size)
  bb=ImageChops.difference(im,Image.new('RGB',im.size,im.getpixel((im.width-5,im.height//2)))).convert('L').point(lambda v:255 if v>12 else 0).getbbox();print(bb)
  im.save(f'front{k}.png'); im.thumbnail((440,900)); S.paste(im,(n*450,0))
S.save('fronts.png')
E
