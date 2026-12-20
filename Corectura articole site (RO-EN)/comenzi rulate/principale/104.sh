# 2026-12-04T00:22:04 | Fix naraționale; add decisive typo-vs-invented rule
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py occultum-occultorum.html "naraționale" "narative"; cat >> INSTRUCTIONS_RO.md <<'EOF'

## Strange words: typo or invented? DECIDE, don't defer
Read the sentence and the context. The author's invented words are exotic, symbol-like coinages (often capitalized,
Latin/Greek-sounding, e.g. "Asetothysion", "Syrapher-Nupitho"), usually explained right after. A word that is ALMOST a
real Romanian word and fits the sentence once corrected is a TYPO — fix it (e.g. "inelagabile" → "inegalabile",
"naraționale" → "narative", "arbitrul uman" → "arbitriul", "fugar" → "vulgar", "cazuale" → "cauzale").
Same for wrong pronoun/person (meu/tău, sale/tale), a missing small word, or an obvious word swap: choose the reading that
makes the sentence correct and coherent, and fix it. You know Romanian well — use that knowledge. Leave a passage only if
two readings are genuinely equally plausible, and say which you would pick.
EOF
cp INSTRUCTIONS_RO.md /dev/null; python - <<'PYEOF'
p='INSTRUCTIONS.md'; t=open(p,encoding='utf-8').read()
t+='''
## Strange RO words: typo or invented? DECIDE
Invented words are exotic symbol-like coinages; a word that is almost a real Romanian word and fits once corrected is a
typo — fix it in RO (ro_fixes.json) and translate the intended meaning (e.g. "inelagabile" → "inegalabile",
"naraționale" → "narative"). Same for wrong pronoun/person, missing small words, obvious swaps. Use your Romanian
knowledge; leave only genuinely 50/50 cases, stating your preferred reading.
'''
open(p,'w',encoding='utf-8').write(t)
PYEOF
echo done
