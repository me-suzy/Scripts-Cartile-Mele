# 2026-12-03T12:05:35 | Protect author's spacing style; log revert task
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat >> INSTRUCTIONS_RO.md <<'EOF'
- The author's habit of putting a space before "!" and "?" (e.g. "Leadership !") is HIS STYLE — do NOT remove those spaces.
  Also keep his straight quotes and his punctuation style. Fix only real errors.
EOF
echo "- REVERT: unele loturi O (O001, O017 ...) au scos spatiul dinainte de '!'/'?' (stilul autorului) - de refacut din ro_fixes.log" >> de_verificat.md
