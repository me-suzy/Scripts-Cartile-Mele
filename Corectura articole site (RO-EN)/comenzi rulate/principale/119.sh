# 2026-12-04T00:27:36 | Show context of two garbled sentences
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import re
for f,k in [("tesatorul-neindemanatic-nu-potriveste-firele-urzelii-in-mod-egal.html","valorii de înșiși"),("regizorul-productiilor-stiintifice.html","instinctive, cât")]:
    t=open(f,encoding="utf-8").read(); i=t.find(k); print(f, re.sub("<[^>]+>","",t[i-400:i+200]) if i>=0 else "NOTFOUND"); print("----")
EOF
