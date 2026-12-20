# 2026-11-25T20:18:12 | Inspect "nu este necunoscut" context
cd "/e/Carte/BB/17 - Site Leadership/Principal"; grep -o ".\{0,80\}Autorul nu este necunoscut.\{0,200\}" ro/*.html | head -2; grep -io ".\{0,80\}author is not unknown.\{0,150\}" en/the-forgotten-holiness-of-small-things.html
