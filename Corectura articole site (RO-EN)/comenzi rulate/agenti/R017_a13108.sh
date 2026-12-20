# 2026-12-03T02:02:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017; ls corrections/R017 2>/dev/null

# 2026-12-03T02:02:25 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 0

# 2026-12-03T02:02:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 1

# 2026-12-03T02:02:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 2

# 2026-12-03T02:03:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 3

# 2026-12-03T02:03:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 4

# 2026-12-03T02:03:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 5

# 2026-12-03T02:04:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 6

# 2026-12-03T02:04:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 7

# 2026-12-03T02:04:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 8

# 2026-12-03T02:05:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 9

# 2026-12-03T02:05:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 10

# 2026-12-03T02:06:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 11

# 2026-12-03T02:06:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 12

# 2026-12-03T02:06:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 13

# 2026-12-03T02:06:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R017 14

# 2026-12-03T02:07:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R017

# 2026-12-03T07:02:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,200p apply.py

# 2026-12-03T07:02:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R017 | grep -v "already changed" ; python ro_fix.py --batch corrections/R017/ro_fixes.json

# 2026-12-03T07:02:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R017/ro_fixes_pd.json
