# 2026-12-02T21:19:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 && ls corrections/R010 2>/dev/null

# 2026-12-02T21:19:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 0

# 2026-12-02T21:19:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/R010 && echo '{}' > corrections/R010/the-unmasking-part-two.html.json && python show.py R010 1

# 2026-12-02T21:20:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 2

# 2026-12-02T21:20:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && echo '{}' > corrections/R010/the-unseen-lesson-of-the-soul.html.json && python show.py R010 3

# 2026-12-02T21:20:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 4

# 2026-12-02T21:21:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 5

# 2026-12-02T21:21:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 6

# 2026-12-02T21:22:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 7

# 2026-12-02T21:23:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 8

# 2026-12-02T21:23:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 9

# 2026-12-02T21:24:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 10; python show.py R010 11

# 2026-12-02T21:25:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R010 12

# 2026-12-02T21:25:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R010 2>&1 | tail -40

# 2026-12-03T02:02:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R010/ro_fixes.json 2>&1 | tail -60
