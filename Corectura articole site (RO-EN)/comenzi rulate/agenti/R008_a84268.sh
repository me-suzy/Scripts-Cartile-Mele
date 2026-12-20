# 2026-12-02T21:19:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 && ls corrections/R008 2>/dev/null

# 2026-12-02T21:19:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 0

# 2026-12-02T21:19:40 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R008"; cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; head -50 apply.py

# 2026-12-02T21:20:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 1

# 2026-12-02T21:20:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 2

# 2026-12-02T21:20:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat ro_fix.py | head -60

# 2026-12-02T21:20:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 3

# 2026-12-02T21:21:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 4

# 2026-12-02T21:21:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 5

# 2026-12-02T21:21:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 6

# 2026-12-02T21:22:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 7

# 2026-12-02T21:22:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 8

# 2026-12-02T21:22:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 9

# 2026-12-02T21:23:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 10

# 2026-12-02T21:23:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 11

# 2026-12-02T21:24:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R008" && python - <<'EOF'
import json
f="the-umbrella-is-no-longer-an-umbrella.html.json"
d=json.load(open(f,encoding="utf-8"))
d["E1"]="<p class=\"text_obisnuit\"><em>&quot;Think of a word that refers to a thing &ndash; &quot;umbrella&quot;, for example. When you say the word &quot;umbrella&quot;, you already see the object with your mind&rsquo;s eye. You see a sort of stick that has on top of it folding metal spokes forming an armature for a waterproof material which, once opened, will protect you from the rain. This last detail is very important. The umbrella is not only a thing, but a thing that fulfills a function &ndash; in other words, it serves a purpose.</em></p>"
d["E2"]="<p class=\"text_obisnuit\"><em>The question is as follows: what happens when an object no longer fulfills its function? Does it continue to be the same object or does it turn into something else? When you tear the material off the umbrella, is that umbrella still an umbrella? You open it, raise the spokes above your head, go out in the rain and get soaked. Is it possible to still call this object an umbrella?</em></p>"
d["E3"]="<p class=\"text_obisnuit\"><em>In general, people do so. At most, they say the umbrella is broken. From my point of view, this is a serious mistake, the source of all our problems. From the moment it ceased to serve its initial purpose, the umbrella is no longer an umbrella. It might resemble an umbrella, it might have been an umbrella once, but now it has turned into something else.&quot; *</em></p>"
json.dump(d,open(f,"w",encoding="utf-8"),ensure_ascii=False,indent=0)
EOF
cd .. ; cd .. ; python show.py R008 12

# 2026-12-02T21:24:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R008 13

# 2026-12-02T21:25:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R008 && python ro_fix.py --batch corrections/R008/ro_fixes.json
