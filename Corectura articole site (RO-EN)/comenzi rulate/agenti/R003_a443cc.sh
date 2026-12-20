# 2026-12-02T21:19:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 && ls corrections/R003 2>/dev/null

# 2026-12-02T21:19:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 0

# 2026-12-02T21:20:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 1

# 2026-12-02T21:20:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 2

# 2026-12-02T21:20:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && echo '{}' > corrections/R003/the-special-flexibility-of-the-montage-construction.json && python show.py R003 3

# 2026-12-02T21:20:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 4

# 2026-12-02T21:21:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 5

# 2026-12-02T21:21:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 6

# 2026-12-02T21:21:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 7

# 2026-12-02T21:22:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 8

# 2026-12-02T21:22:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 9

# 2026-12-02T21:23:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 10

# 2026-12-02T21:23:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 11

# 2026-12-02T21:23:55 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 12

# 2026-12-02T21:24:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R003 13

# 2026-12-02T21:25:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R003 2>&1 | tail -40

# 2026-12-02T21:25:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R003; echo "exit=$?"; ls; head -50 apply.py

# 2026-12-02T21:25:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R003" && for f in *.json; do [ "$f" = ro_fixes.json ] && continue; case "$f" in *.html.json) ;; *) mv "$f" "${f%.json}.html.json";; esac; done; ls; cd ../.. && python apply.py R003

# 2026-12-02T21:25:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R003/ro_fixes.json
