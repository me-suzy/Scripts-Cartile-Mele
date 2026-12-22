# Reface cartea "Leadership pe intelesul tuturor" din FINAL.docx (folderul cartii).
# Rezultatul apare in subfolderul "rezultat": b9_n.docx si b9_n.pdf.
# Fisierele "CARTE FINALA" existente si FINAL.docx nu sunt atinse.
# Utilizare:  .\REFA-CARTEA-9.ps1
$env:PYTHONIOENCODING = 'utf8'
$out = Join-Path $PSScriptRoot 'rezultat'
New-Item -ItemType Directory -Force $out | Out-Null
Copy-Item "$PSScriptRoot\*.py","$PSScriptRoot\*.json","$PSScriptRoot\*.jpg" $out -Force
Push-Location $out
try {
  # pasul 1 se sare daca exista deja copia de lucru b9_orig.docx in "rezultat"
  if (-not (Test-Path 'b9_orig.docx')) { python conv9.py } else { $global:LASTEXITCODE = 0 }
  if ($LASTEXITCODE -eq 0) { python fin9.py }
  if ($LASTEXITCODE -eq 0) { python check9.py }
} finally { Pop-Location }
Write-Host "Gata. Cauta b9_n.docx si b9_n.pdf in: $out"
