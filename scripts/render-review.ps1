$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Review = Join-Path $Root 'tmp\review'
New-Item -ItemType Directory -Path $Review -Force | Out-Null

$Examples = @('paper', 'working-paper', 'book', 'manual', 'handout', 'literary')
foreach ($Name in $Examples) {
  $Input = Join-Path $Root ("examples/$Name/main.typ")
  $Output = Join-Path $Review ($Name + '-{p}.png')
  & typst compile --root $Root $Input $Output --ppi 120
  if ($LASTEXITCODE -ne 0) { throw "Review render failed: $Name" }
}
foreach ($Example in @('lesson/student', 'lesson/teacher', 'reading/main', 'literary/centered', 'literary/poem')) {
  $Input = Join-Path $Root ("examples/$Example.typ")
  $Output = Join-Path $Review (($Example.Replace('/', '-')) + '-{p}.png')
  & typst compile --root $Root $Input $Output --ppi 120
  if ($LASTEXITCODE -ne 0) { throw "Review render failed: $Example" }
}
Write-Output "Rendered review pages to $Review"
