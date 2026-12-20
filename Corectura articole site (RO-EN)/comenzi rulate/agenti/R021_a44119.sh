# 2026-12-03T02:04:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 && ls corrections/R021 2>/dev/null

# 2026-12-03T02:04:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 0

# 2026-12-03T02:04:33 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R021" && cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 1 && python show.py R021 3

# 2026-12-03T02:05:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 2 && python show.py R021 4

# 2026-12-03T02:06:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 5 && python show.py R021 6 > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a6.txt

# 2026-12-03T02:06:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/R021/what-is-the-autobiographical-nature-of-the-film.html.json <<'EOF'
{
"E12": "<p class=\"text_obisnuit\"><span class=\"text_obisnuit2\">* Note:</span> Ion Barna <em>- Eisenstein</em>, Editura Tineretului, 1966.</p>"
}
EOF
cat /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a6.txt

# 2026-12-03T02:06:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/R021/what-is-the-phoenix.html.json <<'EOF'
{
"E22": "<p class=\"text_obisnuit\"><span class=\"text_obisnuit2\">The Phoenix </span>is a mysterious labyrinth, the sacred space of knowledge, into which few dare to enter, and even fewer manage to find their way out. The architect of this labyrinth is not only a creator of spaces, but an opener of new perspectives in the interpretation and use of the world, given that every element is strategically placed to facilitate a revelatory experience.</p>",
"E23": "<p class=\"text_obisnuit\">Initiation into the mysteries of this sanctuary is, in itself, an experience that shapes your perception of the world and of your role in deciphering and obeying certain unwritten laws of nature and divinity. In a context where reality and symbolism intertwine in the design of this sanctuary, how should you interpret those secret, closed passages whose access is strictly controlled by the ventilation engineers? </p>",
"E24": "<p class=\"text_obisnuit\"><span class=\"text_obisnuit2\">* Note: </span>Rachet, Guy <em>- Keops și conjurația Ibisului</em> (<em>Cheops and the Conspiracy of the Ibis</em>), Editura Lucman, 2003.</p>"
}
EOF
python show.py R021 7; python show.py R021 8

# 2026-12-03T02:07:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 9; python show.py R021 10

# 2026-12-03T02:07:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && echo '{}' > corrections/R021/what-it-looks-like-see-pictures-of-the-taps-on-an-ariston-boiler.html.json && grep -c "" ../corectura_pipeline/INSTRUCTIONS.md >/dev/null; ls; 

# 2026-12-03T07:02:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n '/Song lyrics/,$p' INSTRUCTIONS.md

# 2026-12-03T07:02:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 11; python show.py R021 12

# 2026-12-03T07:02:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && echo '{}' > corrections/R021/what-only-i-was-given-to-see.html.json

# 2026-12-03T07:02:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 13

# 2026-12-03T07:03:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R021 14; python show.py R021 15

# 2026-12-03T07:03:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/qfix.py <<'EOF'
import subprocess, json, re, sys
fixes = [
 (2, "what-is-love-in-the-context-of-the-meaning-of-the-self.html", "E1", [("Was it love? Give love.", "Was it love? Yes, love.")]),
 (4, "what-is-or-who-is-god.html", "E2", [("It unites love and hate", "In Him are united love and hate"), ("so that nothing contradicts God", "so that nothing is in contradiction in God")]),
 (6, "what-is-the-phoenix.html", "E8", [("more than one hundred and fifty feet high. steps.", "more than one hundred and fifty paces high.")]),
 (14, "what-s-going-on-here.html", "E3", [("by knowing the revolting of the thoughts", "by knowing the turmoil of the thoughts")]),
]
for idx, fn, key, reps in fixes:
    out = subprocess.run([sys.executable, "show.py", "R021", str(idx)], capture_output=True, text=True, encoding="utf-8").stdout
    m = re.search(r"^%s: (.*)$" % key, out, re.M)
    p = m.group(1)
    for a, b in reps:
        assert a in p, (fn, a); p = p.replace(a, b)
    path = "corrections/R021/" + fn + ".json"
    d = json.load(open(path, encoding="utf-8")); d[key] = p
    json.dump(d, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=0)
    print("ok", fn, key)
EOF
PYTHONIOENCODING=utf-8 python /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/qfix.py

# 2026-12-03T07:04:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python apply.py R021 && PYTHONIOENCODING=utf-8 python ro_fix.py --batch corrections/R021/ro_fixes.json
