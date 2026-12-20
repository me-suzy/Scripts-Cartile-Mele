export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; tail -c 6500 "/c/Users/necul/.claude/projects/E--Carte-BB-----carti-scrise-de-bebe/eb25587a-7bef-4264-a4a6-c28b9c1685b5/tool-results/bnpjufrs3.txt"; python - <<'E'
import zipfile,re
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
for k in ('b20','b10','b11','b13','ref'):
  z=zipfile.ZipFile(F[k]);s=z.read('word/settings.xml').decode()
  print(k,'evenOdd' ,'evenAndOddHeaders' in s,'mirror' in s, re.findall('<w:(?:compatSetting|documentProtection)[^>]+>',s)[:6],[n for n in z.namelist() if 'media' in n or 'foot' in n])
  for n in z.namelist():
    if re.search(r'footer\d',n): print('  ',n,re.sub(r' xmlns:\w+="[^"]*"','',z.read(n).decode())[56:700])
  print(re.findall(r'<w:docDefaults>.*?</w:docDefaults>|<w:style w:type="paragraph" w:default="1".*?</w:style>|<w:style [^>]*w:styleId="NormalWeb".*?</w:style>',z.read('word/styles.xml').decode(),re.S))
import fitz
for k in ('b20','b10','b11','b13'):
  import glob,os
  for f in glob.glob(glob.escape(os.path.dirname(F[k]))+'/*.pdf'):
    p=fitz.open(f);print(f,p.page_count,p[0].rect, p.needs_pass)
from PIL import Image
ims=[]
for k in ('20','10','11','13'):
  ims.append(Image.open(glob.glob(B+k+' - */*Custom 4*.png')[0]).convert('RGB'));print(ims[-1].size);ims[-1].thumbnail((700,500))
s=Image.new('RGB',(1400,1000),'gray')
for n,i in enumerate(ims): s.paste(i,(n%2*700,n//2*500))
s.save('covers.png')
E
