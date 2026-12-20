# 2026-12-02T21:25:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 && ls corrections/R012 2>/dev/null

# 2026-12-02T21:25:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 0

# 2026-12-02T21:25:31 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; ls corrections | head; python show.py R012 1

# 2026-12-03T02:02:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 2

# 2026-12-03T02:03:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 3

# 2026-12-03T02:03:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 4

# 2026-12-03T02:03:55 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 5

# 2026-12-03T02:04:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 6

# 2026-12-03T02:04:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 7

# 2026-12-03T02:05:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 8

# 2026-12-03T02:05:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 9

# 2026-12-03T02:05:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R012" && python - <<'EOF'
p='the-white-manifesto-of-solidarity.html.json'
s=open(p,encoding='utf-8').read()
s=s.replace('you convey.</p",','you convey.</p>",').replace('Rom&acirc;neasc&abreve;','Românească')
open(p,'w',encoding='utf-8').write(s)
import json;json.load(open(p,encoding='utf-8'));print('ok')
EOF
cd ../.. && python show.py R012 10

# 2026-12-03T02:06:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 11

# 2026-12-03T02:06:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 12

# 2026-12-03T02:06:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R012 13

# 2026-12-03T02:07:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R012 2>&1 | tail -40

# 2026-12-03T07:02:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n '/## Song lyrics/,$p' INSTRUCTIONS.md

# 2026-12-03T07:02:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -60 apply.py

# 2026-12-03T07:02:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R012" && python - <<'EOF'
import json
p='the-witchcraft-of-a-masterpieces-creator.html.json'
d=json.load(open(p,encoding='utf-8'))
d["E2"]='<p class="text_obisnuit"><em>Nowhere can you find such a unity of ideas in such a variety of events, in so evident a form. It captivates hypnotically. And as far as the composition is concerned, this means that we are dealing with a fugue of a scope that perhaps cannot be found anywhere even in my own work. There is no line, no situation that does not render "under a new angle the same theme", and the method of montage is the method of the fugue. <span class="text_obisnuit2">*</span></em></p>'
json.dump(d,open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
p='the-witness-of-all-ages-of-the-world.html.json'
d=json.load(open(p,encoding='utf-8'))
d["E4"]='<p class="text_obisnuit"><em>&ldquo;I headed resolutely towards the labyrinth. For the first time I came here alone, the long shadows cast by the lantern on the floor terrified me like the phantoms of the previous night. I was afraid at all times that I will end up in front of another mirror, because such is the magic of mirrors that even though you know they are mirrors, they do not cease to unsettle you.&rdquo;</em></p>'
json.dump(d,open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
EOF
cd ../.. && python apply.py R012 | grep -v "already changed" ; python ro_fix.py --batch corrections/R012/ro_fixes.json
