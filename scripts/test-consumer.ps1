param(
  [Parameter(Mandatory = $true)]
  [string]$ConsumerRoot,

  [Parameter(Mandatory = $true)]
  [string]$Entry,

  [string]$Output = (Join-Path ([System.IO.Path]::GetTempPath()) 'personal-typst-kit-consumer-smoke.pdf'),

  [string]$PackagePath = (Join-Path ([System.IO.Path]::GetTempPath()) ("personal-typst-kit-" + [guid]::NewGuid().ToString("N")))
)

$ErrorActionPreference = 'Stop'
$KitRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$ConsumerRoot = (Resolve-Path -LiteralPath $ConsumerRoot).Path
$EntryCandidate = if ([System.IO.Path]::IsPathRooted($Entry)) {
  $Entry
} else {
  Join-Path $ConsumerRoot $Entry
}
$EntryPath = (Resolve-Path -LiteralPath $EntryCandidate).Path
$ConsumerPrefix = $ConsumerRoot.TrimEnd(
  [System.IO.Path]::DirectorySeparatorChar,
  [System.IO.Path]::AltDirectorySeparatorChar
) + [System.IO.Path]::DirectorySeparatorChar

if ($EntryPath -ne $ConsumerRoot -and -not $EntryPath.StartsWith($ConsumerPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
  throw 'Entry must resolve inside ConsumerRoot'
}

$Output = [System.IO.Path]::GetFullPath($Output)
$PackagePath = [System.IO.Path]::GetFullPath($PackagePath)
$OutputDirectory = Split-Path -Parent $Output
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
New-Item -ItemType Directory -Path $PackagePath -Force | Out-Null

& (Join-Path $KitRoot 'scripts\install-local.ps1') -DestinationRoot $PackagePath
if ($LASTEXITCODE -ne 0) { throw 'Temporary package installation failed' }

$Version = (Select-String -LiteralPath (Join-Path $KitRoot 'typst.toml') -Pattern '^version = "([^"]+)"').Matches.Groups[1].Value
$Expected = Join-Path $PackagePath "local\personal-typst-kit\$Version\lib.typ"
$Deps = Join-Path $PackagePath ("deps-" + [guid]::NewGuid().ToString('N') + ".json")
& typst compile --package-path $PackagePath --root $ConsumerRoot --deps $Deps $EntryPath $Output
if ($LASTEXITCODE -ne 0) { throw 'Consumer smoke compile failed' }

# An old import can still compile if the caller supplies a shared package directory.
$Inputs = (Get-Content -LiteralPath $Deps -Encoding UTF8 -Raw | ConvertFrom-Json).inputs
$Kits = @($Inputs | Where-Object { $_ -match '[\\/]local[\\/]personal-typst-kit[\\/][^\\/]+[\\/]lib\.typ$' } |
  ForEach-Object { [IO.Path]::GetFullPath($_.Replace('\\?\', '')) } | Select-Object -Unique)
if ($Kits.Count -ne 1 -or $Kits[0] -ne [IO.Path]::GetFullPath($Expected)) {
  throw "Consumer must import the staged package $Expected. Found: $Kits"
}
Write-Output "Verified package @local/personal-typst-kit:$Version"
Write-Output "Consumer smoke test passed: $Output"
$global:LASTEXITCODE = 0
