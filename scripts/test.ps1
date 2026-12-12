$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Build = Join-Path $Root 'build'
New-Item -ItemType Directory -Path $Build -Force | Out-Null

$Examples = @(
  'paper/main.typ',
  'working-paper/main.typ',
  'book/main.typ',
  'manual/main.typ',
  'handout/main.typ',
  'lesson/student.typ',
  'lesson/teacher.typ',
  'reading/main.typ',
  'literary/main.typ',
  'literary/centered.typ',
  'literary/poem.typ',
  'themes/teal.typ',
  'themes/ink.typ',
  'themes/warm.typ',
  'themes/blue.typ'
)

foreach ($Example in $Examples) {
  $Input = Join-Path $Root ('examples/' + $Example)
  $Name = ($Example -replace '[\\/]', '-') -replace '\.typ$', ''
  & typst compile --root $Root $Input (Join-Path $Build ($Name + '.pdf'))
  if ($LASTEXITCODE -ne 0) { throw "PDF compile failed: $Example" }
  & typst compile --root $Root --features html $Input (Join-Path $Build ($Name + '.html'))
  if ($LASTEXITCODE -ne 0) { throw "HTML compile failed: $Example" }
}

$Valid = Get-ChildItem -LiteralPath (Join-Path $Root 'tests') -Filter '*.typ' -File |
  Where-Object { $_.Name -notin @('default-density.typ', 'package-import.typ') } |
  Select-Object -ExpandProperty Name
foreach ($Fixture in $Valid) {
  $Input = Join-Path $Root ('tests/' + $Fixture)
  $Name = $Fixture -replace '\.typ$', ''
  & typst compile --root $Root $Input (Join-Path $Build ($Name + '.pdf'))
  if ($LASTEXITCODE -ne 0) { throw "PDF compile failed: $Fixture" }
  & typst compile --root $Root --features html $Input (Join-Path $Build ($Name + '.html'))
  if ($LASTEXITCODE -ne 0) { throw "HTML compile failed: $Fixture" }
}

# Check every profile's omitted-theme default and the explicit density escape hatches.
foreach ($Profile in @('paper', 'working-paper', 'book', 'manual', 'handout', 'literary')) {
  $Densities = if ($Profile -eq 'handout') { @('default', 'normal', 'compact', 'custom') } else { @('default') }
  foreach ($Density in $Densities) {
    $Input = Join-Path $Root 'tests/default-density.typ'
    $Name = "density-$Profile-$Density"
    & typst compile --root $Root --input "profile=$Profile" --input "density=$Density" $Input (Join-Path $Build ($Name + '.pdf'))
    if ($LASTEXITCODE -ne 0) { throw "PDF density check failed: $Profile/$Density" }
    & typst compile --root $Root --features html --input "profile=$Profile" --input "density=$Density" $Input (Join-Path $Build ($Name + '.html'))
    if ($LASTEXITCODE -ne 0) { throw "HTML density check failed: $Profile/$Density" }
  }
}

$PackagePath = Join-Path $Build 'packages'
& (Join-Path $PSScriptRoot 'install-local.ps1') -DestinationRoot $PackagePath
& typst compile --package-path $PackagePath (Join-Path $Root 'tests/package-import.typ') (Join-Path $Build 'package-import.pdf')
if ($LASTEXITCODE -ne 0) { throw 'Local package import failed' }

$Invalid = Get-ChildItem -LiteralPath (Join-Path $Root 'tests/invalid') -Filter '*.typ' -File
foreach ($Fixture in $Invalid) {
  $Header = Get-Content -LiteralPath $Fixture.FullName -TotalCount 1 -Encoding UTF8
  if ($Header -notmatch '^// expect: (.+)$') { throw "Missing expected error: $Fixture" }
  $Expected = $Matches[1]
  $ErrorActionPreference = 'Continue'
  $Log = & typst compile --diagnostic-format short --root $Root $Fixture.FullName (Join-Path $Build 'invalid.pdf') 2>&1
  $ExitCode = $LASTEXITCODE
  $ErrorActionPreference = 'Stop'
  if ($ExitCode -eq 0 -or -not (($Log | Out-String).Contains($Expected))) {
    throw "Expected '$Expected' from $Fixture, got: $Log"
  }
}

Write-Output 'All personal-typst-kit tests passed.'
$global:LASTEXITCODE = 0
