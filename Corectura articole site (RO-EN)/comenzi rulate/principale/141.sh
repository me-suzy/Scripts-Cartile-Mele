# 2026-12-04T05:22:13 | Apply space before ! everywhere (skip script pages)
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -i 's/        if not m: continue/        if not m or re.search(r"<script|<style",m.group(1),re.I): continue/' excl_space.py && python excl_space.py --fix | tail -1 && python excl_space.py | tail -1
