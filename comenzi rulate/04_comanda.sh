cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import docx
from lxml import etree
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
d=docx.Document(F['ref']);ch=list(d.element.body)
for i in [14,31,32,33,34,35,36]+list(range(222,232)):
  print(i,etree.tostring(ch[i],encoding='unicode').replace(' xmlns:','\0').split('\0')[0][:30], __import__('re').sub(r' xmlns:\w+="[^"]*"','',etree.tostring(ch[i],encoding='unicode'))[:1700]);print()
import zipfile
z=zipfile.ZipFile(F['ref']);print([(n.filename,n.file_size) for n in z.infolist()])
import fitz
p=fitz.open(F['ref'].replace('.docx','.pdf'));print(p.page_count)
for i in [0,1,2,3,9,10,11,12,13,14]: p[i].get_pixmap(dpi=60).save(f'ref{i}.png')
from PIL import Image
ims=[Image.open(f'ref{i}.png') for i in [0,1,2,3,9,10,11,12,13,14]]
w,h=max(i.width for i in ims),max(i.height for i in ims);s=Image.new('RGB',(w*5,h*2),'gray')
for n,i in enumerate(ims): s.paste(i,(n%5*w,n//5*h))
s.save('refsheet.png')
E
