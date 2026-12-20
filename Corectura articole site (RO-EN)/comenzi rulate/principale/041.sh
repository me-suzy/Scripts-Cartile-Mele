# 2026-11-25T20:12:25 | Add RO-typo rule to agent instructions
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && cat >> INSTRUCTIONS.md <<'EOF'

## Typos in the ROMANIAN original (new rule — do this too)
The Romanian text is the source of meaning. When a Romanian word is ambiguous or misspelled (missing diacritics that change
meaning, e.g. "valuri" written for "văluri"; letters swapped; garbled text; wrong name spelling; obvious typo like "sciitor"
for "scriitor"), translate the INTENDED meaning into English AND fix the Romanian:
- Collect RO fixes in `corrections/batch_007/ro_fixes.json` as a JSON list:
  `[{"ro": "<ro file>.html", "old": "<exact text as it appears in the RO html>", "new": "<corrected text>"}]`
  `old` must be a short exact snippet (a few words, enough to be unique inside the article body), copied exactly from
  `show.py` output (it prints the raw html). Only fix clear errors; never restyle the author's Romanian. Keep his
  foreign-language insertions as they are.
- Run `python ro_fix.py --batch corrections/batch_007/ro_fixes.json` after apply.py and report each RO fix in your answer.
  ("found 0 times" means the snippet wasn't exact — fix it and rerun just that entry.)
EOF
tail -3 INSTRUCTIONS.md
