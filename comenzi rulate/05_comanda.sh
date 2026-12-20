export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import docx,re
from lxml import etree
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
d=docx.Document(F['ref']);ch=list(d.element.body)
for i in [31,32,33,34,35,36,223,224,225,226,228,ch.index(ch[-1])]:
  print(i,re.sub(r' xmlns:\w+="[^"]*"','',etree.tostring(ch[i],encoding='unicode'))[:2600]);print()
import zipfile
z=zipfile.ZipFile(F['ref']);print([(n.filename,n.file_size) for n in z.infolist()])
for n in z.namelist():
  if 'footer' in n or 'header' in n: print(n,re.sub(r' xmlns:\w+="[^"]*"','',z.read(n).decode())[:1500])
import fitz
p=fitz.open(F['ref'].replace('.docx','.pdf'));print(p.page_count)
from PIL import Image
L=[0,1,2,3,9,10,11,12,13,14]
for i in L: p[i].get_pixmap(dpi=70).save(f'ref{i}.png')
ims=[Image.open(f'ref{i}.png') for i in L]
w,h=max(i.width for i in ims),max(i.height for i in ims);s=Image.new('RGB',(w*5,h*2),'gray')
for n,i in enumerate(ims): s.paste(i,(n%5*w,n//5*h))
s.save('refsheet.png')
E
