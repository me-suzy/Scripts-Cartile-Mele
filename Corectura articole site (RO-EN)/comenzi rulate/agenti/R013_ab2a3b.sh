# 2026-12-02T21:25:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013; ls corrections/R013 2>/dev/null

# 2026-12-02T21:25:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 0

# 2026-12-02T21:25:23 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R013"

# 2026-12-02T21:25:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 1

# 2026-12-03T02:02:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 2

# 2026-12-03T02:02:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 3

# 2026-12-03T02:03:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 4

# 2026-12-03T02:03:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 5

# 2026-12-03T02:03:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 6

# 2026-12-03T02:04:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 7

# 2026-12-03T02:04:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 8

# 2026-12-03T02:04:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 9

# 2026-12-03T02:05:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 10

# 2026-12-03T02:05:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 11

# 2026-12-03T02:05:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 12

# 2026-12-03T02:06:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 13

# 2026-12-03T02:06:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R013 14

# 2026-12-03T02:07:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R013 2>&1 | tail -40

# 2026-12-03T02:07:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "not unique" -B10 -A5 apply.py | head -50

# 2026-12-03T02:07:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R013/ro_fixes.json 2>&1 | grep -v "replaced 1\b" | tail -30; python ro_fix.py --batch corrections/R013/ro_fixes.json 2>&1 | head -3

# 2026-12-03T02:07:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R013/ro_fixes.json 2>&1 | grep -c "found 0"; python ro_fix.py --batch corrections/R013/ro_fixes.json 2>&1 | grep -v "found 0"
