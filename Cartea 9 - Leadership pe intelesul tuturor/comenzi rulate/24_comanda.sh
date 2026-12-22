export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad/b9"; python -c "
from sheet import sheet
sheet('b9_n.pdf',list(range(0,16)),'n1.png',8,40)
import json; g,p=json.load(open('b9.json')); c=sorted(set(p.values()))
sheet('b9_n.pdf',[x-1 for x in c[:16]],'n2.png',8,40)
sheet('b9_n.pdf',[x-1 for x in c[-16:]]+[],'n3.png',8,40)
sheet('b9_n.pdf',list(range(247,263)),'n4.png',8,40)
"
