# Compile tous les PDF (problemes, TD 3, partiels blancs) dans ../pdf/.
# Les fichiers auxiliaires (.aux, .log, .out) vont dans un dossier temporaire :
# rien d'autre que les PDF n'entre dans le depot.
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$out  = Join-Path $env:TEMP "gt-pdf-aux"
New-Item -ItemType Directory -Force $out | Out-Null
Set-Location $here
foreach ($f in Get-ChildItem -Filter "*.tex" | Where-Object Name -notlike "preambule*") {
  for ($i = 0; $i -lt 2; $i++) {
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory $out $f.Name | Out-Null
    if ($LASTEXITCODE -ne 0) { Write-Error "Echec : $($f.Name) (voir $out)"; exit 1 }
  }
  Copy-Item (Join-Path $out ($f.BaseName + ".pdf")) (Join-Path $here "..\pdf") -Force
}
