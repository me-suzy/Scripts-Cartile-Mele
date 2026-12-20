# 2026-11-26T16:14:03 | Index memory; add web-verification rule to agent instructions
M="/c/Users/necul/.claude/projects/E--Carte-BB-17---Site-Leadership-alte-Ionel-Balauta-Aryeht-Task-1---Traduce-tot-site-ul-Doar-Google-Web-Andreea-Meditatii-2023-Schimba-numerele-HTML-categorii-in-Principal-2022/memory/MEMORY.md"; echo "- [Verify names on web, don't ask](verify-names-on-web-dont-ask.md) — doubtful real names/titles: web-search variants, fix RO+EN yourself" >> "$M"; cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && cat >> INSTRUCTIONS.md <<'EOF'

## Real names, titles, facts — verify, don't guess
If a real person's name, a book/film/song title, a place or a date looks doubtful (in RO or EN), check it with WebSearch
(search each spelling variant) and use the form real sources confirm, in BOTH the RO fix (ro_fixes.json) and the EN text.
Example: "Artur Silveștri" -> "Artur Silvestri"; "Silvia Mariana Brăescu" -> "Mariana Brăescu Silvestri".
Do not report such items back as questions — fix them. (The author's own invented words are NOT real names: keep the RO form.)
EOF
tail -3 INSTRUCTIONS.md
