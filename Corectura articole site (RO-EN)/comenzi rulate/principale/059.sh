# 2026-11-26T06:12:00 | Add RO-wins rule for invented/foreign words
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'PYEOF'
p='INSTRUCTIONS.md'; t=open(p,encoding='utf-8').read()
add='''- AUTHOR'S INVENTED WORDS AND FOREIGN INSERTIONS: the author often coins words (e.g. "Asetothysion", "Ustedernharus",
  "Momentoscopia") and inserts phrases in Latin, Spanish, Italian, Portuguese, French, English. The ROMANIAN form is ALWAYS
  the correct one: copy the coined word / foreign phrase into the English exactly as it is spelled in the RO (Google Translate
  often altered or translated them). Never translate them, never "correct" their spelling to another language's form.
'''
t=t.replace('- HTML: keep the exact', add+'- HTML: keep the exact',1)
open(p,'w',encoding='utf-8').write(t)
PYEOF
grep -n "INVENTED" INSTRUCTIONS.md; echo "- FINAL sweep: termeni inventati/insertii straine din EN care difera de RO (ex. science-of-the-absolute E6 franceza vs engleza din RO) -> forma din RO" >> de_verificat.md
