# 2026-12-03T19:25:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O036

# 2026-12-03T19:25:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do python show_ro.py O036 $i; done

# 2026-12-03T19:25:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7 8; do python show_ro.py O036 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"; for i in 9 10 11 12 13 14; do python show_ro.py O036 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"; for i in 15 16 17 18 19 20; do python show_ro.py O036 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt"

# 2026-12-03T19:25:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && D="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O036"; mkdir -p "$D"; for i in 4 5 6 7 8; do python show_ro.py O036 $i; done > "$D/b.txt"; for i in 9 10 11 12 13 14; do python show_ro.py O036 $i; done > "$D/c.txt"; for i in 15 16 17 18 19 20; do python show_ro.py O036 $i; done > "$D/d.txt"; head -c 300 "$D/b.txt"

# 2026-12-03T19:27:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O036 && cat > corrections/O036/ro_fixes.json <<'EOF'
[
{"ro":"calitatile-unui-lider-credinta.html","old":"Sper că vorbele mele să nu sune","new":"Sper ca vorbele mele să nu sune"},
{"ro":"calitatile-unui-lider-credinta.html","old":"scriitorul Burke Hegdes","new":"scriitorul Burke Hedges"},
{"ro":"calitatile-unui-lider-perseverenta.html","old":"ca să răzbești dincolo","new":"ca să răzbați dincolo"},
{"ro":"calitatile-unui-lider-perseverenta.html","old":"armator Christofor de Haro","new":"armator Cristofor de Haro"},
{"ro":"calitatile-unui-lider-puterea-de-persuasiune.html","old":"filmul „The Peaceful Warrior”","new":"filmul „Peaceful Warrior”"},
{"ro":"calitatile-unui-lider-responsabilitatea.html","old":"Vinovat de această tragedie","new":"vinovat de această tragedie"},
{"ro":"calitatile-unui-lider-maretia-spirituala.html","old":"Dintr-o dată, toate acele","new":"Dintr-odată, toate acele"},
{"ro":"calitatile-unui-lider-sensibilitatea-sufleteasca.html","old":"profitabile, dar venoase","new":"profitabile, dar veninoase"},
{"ro":"calitatile-unui-lider-spontaneitatea.html","old":"pe regina Ankhensepamon de","new":"pe regina Ankhesenamon de"},
{"ro":"calitatile-unui-lider-spontaneitatea.html","old":"<p class=\"text_obisnuit\">Ankhensepamon, presimțind","new":"<p class=\"text_obisnuit\">Ankhesenamon, presimțind"},
{"ro":"calitatile-unui-lider-puterea-de-patrundere-a-eu-lui-individual.html","old":"nu le-ai prevăzut?</span>Doctorul","new":"nu le-ai prevăzut?</span> Doctorul"},
{"ro":"quid-pro-quo.html","old":"Antoine de Saint-Exupery","new":"Antoine de Saint-Exupéry"},
{"ro":"quid-pro-quo.html","old":"câteodată ca ai dori","new":"câteodată că ai dori"},
{"ro":"quid-pro-quo.html","old":"nu tuburată de tensiuni","new":"nu tulburată de tensiuni"},
{"ro":"quid-pro-quo.html","old":"dai dovadă atât profesionalism","new":"dai dovadă atât de profesionalism"},
{"ro":"quid-pro-quo.html","old":"(Vibrio Cholerae)","new":"(Vibrio cholerae)"}
]
EOF
python ro_fix.py --batch corrections/O036/ro_fixes.json
