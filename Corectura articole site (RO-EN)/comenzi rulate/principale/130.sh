# 2026-12-04T00:34:56 | Check any revert entries that did not apply
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch revert_spaces.json | grep -v ": OK" | grep -v "already applied"; echo done
