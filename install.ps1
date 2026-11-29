param(
    [string]$ModDirectory = (Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Paradox Interactive/Europa Universalis V/mod')
)
$ErrorActionPreference = 'Stop'
$target = Join-Path $ModDirectory 'eu5_korea_name'
$relative = 'main_menu/localization/korean/location_names/goryeo_dynamic_names_l_korean.yml'
$source = Join-Path $PSScriptRoot $relative
$meta = '.metadata/metadata.json'
if (!(Test-Path -LiteralPath $ModDirectory -PathType Container)) { throw "Missing mod directory: $ModDirectory" }
$bytes = [IO.File]::ReadAllBytes($source)
$decoder = [Text.UTF8Encoding]::new($false, $true)
$lines = $decoder.GetString($bytes) -split '\r?\n'
if ($lines[0] -cne ([char]0xfeff + 'l_korean:')) { throw 'Invalid BOM or localization header' }
$keys = @{}
foreach ($line in $lines[1..($lines.Length - 1)]) {
    if (!$line.Trim() -or $line.TrimStart().StartsWith('#')) { continue }
    if ($line -cnotmatch '^ +([a-z0-9_]+\.korean_language):\s+"(?:[^"\\]|\\.)+"\s*$') { throw "Invalid localization: $line" }
    if ($keys.ContainsKey($Matches[1])) { throw "Duplicate key: $($Matches[1])" }
    $keys[$Matches[1]] = $true
}
if (!$keys.Count) { throw 'Empty localization' }
$stage = Join-Path ([IO.Directory]::GetParent($ModDirectory).FullName) ([guid]::NewGuid().ToString())
try {
    $stagedFile = Join-Path $stage $relative
    [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($stagedFile)) | Out-Null
    [IO.File]::WriteAllBytes($stagedFile, $bytes)
    if (Test-Path -LiteralPath $target) {
        $installed = Get-Content -LiteralPath (Join-Path $target $meta) -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($installed.id -cne 'eu5_korea_name') { throw "Unexpected mod ID in $target" }
        $dest = Join-Path $target $relative
        [IO.File]::Replace($stagedFile, $dest, [System.Management.Automation.Language.NullString]::Value)
    } else {
        [IO.Directory]::CreateDirectory((Join-Path $stage '.metadata')) | Out-Null
        [IO.File]::Copy((Join-Path $PSScriptRoot $meta), (Join-Path $stage $meta))
        [IO.Directory]::Move($stage, $target)
    }
    Write-Output "Installed $($keys.Count) dynamic names in $target"
} finally {
    if ((Split-Path $stage -Leaf) -match '^[0-9a-f-]{36}$' -and (Test-Path -LiteralPath $stage)) {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
}
