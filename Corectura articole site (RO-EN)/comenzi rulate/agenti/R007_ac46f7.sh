# 2026-12-02T21:19:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 && ls corrections/R007 2>/dev/null

# 2026-12-02T21:19:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/R007 && python show.py R007 0

# 2026-12-02T21:19:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections | head; ls corrections/* | head -5; cat INSTRUCTIONS.md >/dev/null; ls

# 2026-12-02T21:19:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 1

# 2026-12-02T21:20:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 2

# 2026-12-02T21:20:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 3

# 2026-12-02T21:21:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 4

# 2026-12-02T21:21:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 5

# 2026-12-02T21:21:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && echo '{}' > corrections/R007/the-triumph-of-hidden-intelligence.html.json && python show.py R007 6

# 2026-12-02T21:21:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 7

# 2026-12-02T21:21:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 8

# 2026-12-02T21:22:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 9

# 2026-12-02T21:22:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 10

# 2026-12-02T21:23:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 11

# 2026-12-02T21:23:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 12

# 2026-12-02T21:23:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 13

# 2026-12-02T21:24:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R007 14

# 2026-12-02T21:24:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R007 2>&1 | tail -40

# 2026-12-02T21:24:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R007/ro_fixes.json 2>&1 | tail -45
