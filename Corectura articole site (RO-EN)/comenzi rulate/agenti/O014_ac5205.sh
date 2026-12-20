# 2026-12-03T12:02:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O014

# 2026-12-03T12:02:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do python show_ro.py O014 $i; done

# 2026-12-03T12:02:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7; do python show_ro.py O014 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"; for i in 8 9 10 11 12; do python show_ro.py O014 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"; for i in 13 14 15 16; do python show_ro.py O014 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt"; for i in 17 18 19 20 21; do python show_ro.py O014 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/e.txt"; wc -c C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/*.txt

# 2026-12-03T12:03:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && S="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad"; rm -f $S/o14*.txt; for i in 8 9 10 11 12; do python show_ro.py O014 $i >> $S/o14c.txt; done; for i in 13 14 15 16; do python show_ro.py O014 $i >> $S/o14d.txt; done; for i in 17 18 19 20 21; do python show_ro.py O014 $i >> $S/o14e.txt; done; ls -la $S/o14*; head -c 300 $S/o14c.txt

# 2026-12-03T12:03:46 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O014" && ls "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O014"

# 2026-12-03T12:04:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O014/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T12:04:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O014/ro_fixes.json 2>&1 | grep -v ": OK" ; python show_ro.py O014 18 | grep -o "gamă fină, lirica[^ ]*"

# 2026-12-03T12:04:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O014 18 | grep -o ".\{20\}gamă fină, lirica." | od -c | head

# 2026-12-03T12:04:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O014/ro_fixes_retry.json <<'EOF'
[{"ro": "descrierea-vietii-artistului-in-limbajul-culorii.html", "old": "o gamă fină, lirica.", "new": "o gamă fină, lirică."}]
EOF
python ro_fix.py --batch corrections/O014/ro_fixes_retry.json
