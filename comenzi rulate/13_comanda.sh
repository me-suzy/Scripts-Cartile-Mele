export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
import docx,re,zipfile
from lxml import etree
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
def X(e): return re.sub(r' (xmlns:\w+|w:rsid\w*|w14:\w+)="[^"]*"','',etree.tostring(e,encoding='unicode'))
for k,L in (('b20',[37,57,59,112,274,275,276,301]),('b10',[0,1,101,102,105,106,165,167,168,184,218]),('b11',[221,223,224]),('b13',[40,526,527,528])):
  d=docx.Document(F[k]);ch=list(d.element.body)
  print('#####',k,X(ch[-1]))
  z=zipfile.ZipFile(F[k])
  for n in z.namelist():
    if 'footer' in n: print(n, re.sub('<[^>]+>','|',z.read(n).decode())[-200:])
  for i in L: print(i,X(ch[i])[:1500]);print()
import PIL.Image as I,glob
for g in ('20','10','11','13'):
  for f in glob.glob(B+g+' - */*Custom 4*.png')+glob.glob(B+g+' - */*COPERTA*.png'): print(f,I.open(f).size)
E
for k in b10 b11; do awk -F'|' '$8!="" && $1+0>100 && $1+0<235 && length($8)<140' $k.txt | cut -c1-200; done
sed -n '/^586|/,/^600|/p;/^1032|/,/^1045|/p;/^1440|/,/^1452|/p;/^1933|/,/^1946|/p' b10.txt
