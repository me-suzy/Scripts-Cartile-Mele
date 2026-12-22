export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python -c "
from sheet import sheet
sheet('b9_n.pdf',[200,201,202,203,220,221,222,223],'n5.png',8,45)
import fitz; P=fitz.open('b9_n.pdf')
for p in (201,202,203,221,222,223): print(p+1,repr(P[p].get_text()[-200:]))
"
