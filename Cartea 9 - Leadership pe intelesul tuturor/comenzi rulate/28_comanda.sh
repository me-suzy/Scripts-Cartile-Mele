export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
import docx,re
from docx.oxml.ns import qn
from build9 import T,isline,empty
D=docx.Document('b9_orig.docx'); ch=list(D.element.body)
i=[n for n,e in enumerate(ch) if 'Luaţi întotdeauna deciziile cele mai înţelepte' in T(e)][0]
for e in ch[i-1:i+12]:
  print(isline(e),empty(e),T(e)[:40], re.sub(r'\s+',' ',e.xml)[:200] if isline(e) else '')
x=[e for e in ch[i:i+12] if isline(e)][0]
print(re.findall(r'<w:pPr>.*?</w:pPr>',x.xml,re.S)[0][:600]); print(re.findall(r'style="[^"]*"',x.xml))
# how many box-closing lines have empties before / after
E
