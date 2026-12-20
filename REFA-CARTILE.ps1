# Reface cartile din fisierele "++... - corectat.docx".
# Rezultatele apar in subfolderul "rezultat"; cartile "CARTE FINALA" existente nu sunt atinse.
# Utilizare:  .\REFA-CARTILE.ps1            (toate cele patru)
#             .\REFA-CARTILE.ps1 b10        (doar una: b10, b11, b13 sau b20)
param([string[]]$Carti = @('b10','b11','b13','b20'))
$env:PYTHONIOENCODING = 'utf8'
$out = Join-Path $PSScriptRoot 'rezultat'
New-Item -ItemType Directory -Force $out | Out-Null
Copy-Item "$PSScriptRoot\*.py","$PSScriptRoot\*.json","$PSScriptRoot\*.jpg","$PSScriptRoot\*.png" $out -Force
Push-Location $out
try {
  foreach ($k in $Carti) {
    python fin2.py $k
    if ($LASTEXITCODE -eq 0) { python check.py $k }
  }
} finally { Pop-Location }
Write-Host "Gata. Cauta bXX_n.docx si bXX_n.pdf in: $out"
