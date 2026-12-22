export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python - <<'E'
import docx,re,collections
from docx.oxml.ns import qn
from build9 import T,isline,empty
D=docx.Document('b9_orig.docx'); ch=list(D.element.body)
c=collections.Counter()
for e in ch:
  if isline(e): c[tuple(re.findall(r'(?:from|to)="([^"]*)"',e.xml))]+=1
print(c.most_common(12))
E
