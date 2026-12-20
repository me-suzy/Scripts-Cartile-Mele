# 2026-12-03T12:03:04 | Convert mixed-encoding EN file to UTF-8 and re-extract
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'PYEOF'
import os,shutil,codecs
from pair import EN,BACKUP_EN
fn="you-have-no-right-over-me.html"; p=os.path.join(EN,fn)
raw=open(p,"rb").read()
def h(e):
    return (raw[e.start:e.end].decode("cp1252",errors="replace"), e.end)
codecs.register_error("cp1252fb",h)
t=raw.decode("utf-8",errors="cp1252fb")
b=os.path.join(BACKUP_EN,fn)
if not os.path.exists(b): shutil.copy2(p,b)
open(p,"wb").write(t.encode("utf-8")); print("converted, U+FFFD left:", t.count("�"))
PYEOF
python extract.py "you-have-to-have-chaos-in-you-to-give-birth-to-a-star.html" X >/dev/null; python -c "
import json;b=json.load(open('batches/X001.json',encoding='utf-8'));print([x['en'] for x in b][:3])"
