param(
    [string]$ModDirectory = (Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Paradox Interactive/Europa Universalis V/mod')
)
$ErrorActionPreference = 'Stop'
$target = Join-Path $ModDirectory 'eu5_korea_name'
$relativePaths = @(
    'main_menu/localization/korean/location_names/goryeo_dynamic_names_l_korean.yml',
    'main_menu/localization/korean/replace/goryeo_character_names_l_korean.yml',
    'main_menu/localization/korean/replace/goryeo_character_names_dynamic_l_korean.yml',
    'main_menu/localization/korean/replace/goryeo_dynasty_names_l_korean.yml'
)
$meta = '.metadata/metadata.json'
if (!(Test-Path -LiteralPath $ModDirectory -PathType Container)) { throw "Missing mod directory: $ModDirectory" }
$decoder = [Text.UTF8Encoding]::new($false, $true)
$keys = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
$payload = @{}
$counts = @{}
foreach ($relative in $relativePaths) {
    $source = Join-Path $PSScriptRoot $relative
    $bytes = [IO.File]::ReadAllBytes($source)
    $lines = $decoder.GetString($bytes) -split '\r?\n'
    if ($lines[0] -cne ([char]0xfeff + 'l_korean:')) { throw "Invalid BOM or localization header: $relative" }
    $count = 0
    foreach ($line in ($lines | Select-Object -Skip 1)) {
        if (!$line.Trim() -or $line.TrimStart().StartsWith('#')) { continue }
        if ($line -cnotmatch '^ +([A-Za-z0-9_.''-]+):\s+"(?:[^"\\]|\\.)+"\s*(?:#.*)?$') { throw "Invalid localization in $($relative): $line" }
        $key = $Matches[1]
        if ($relative -eq $relativePaths[0] -and $key -cnotmatch '^[a-z0-9_]+\.korean_language$') { throw "Invalid location key: $key" }
        if (!$keys.Add($key)) { throw "Duplicate key: $key" }
        $count++
    }
    if (!$count) { throw "Empty localization: $relative" }
    $payload[$relative] = $bytes
    $counts[$relative] = $count
}
$exists = Test-Path -LiteralPath $target
if ($exists) {
    $installed = Get-Content -LiteralPath (Join-Path $target $meta) -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($installed.id -cne 'eu5_korea_name') { throw "Unexpected mod ID in $target" }
}
$stage = Join-Path ([IO.Directory]::GetParent($ModDirectory).FullName) ([guid]::NewGuid().ToString())
try {
    foreach ($relative in $relativePaths) {
        $stagedFile = Join-Path $stage $relative
        [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($stagedFile)) | Out-Null
        [IO.File]::WriteAllBytes($stagedFile, $payload[$relative])
    }
    if ($exists) {
        foreach ($relative in $relativePaths) {
            $stagedFile = Join-Path $stage $relative
            $dest = Join-Path $target $relative
            [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($dest)) | Out-Null
            if (Test-Path -LiteralPath $dest -PathType Leaf) {
                [IO.File]::Replace($stagedFile, $dest, [System.Management.Automation.Language.NullString]::Value)
            } else {
                [IO.File]::Move($stagedFile, $dest)
            }
        }
    } else {
        [IO.Directory]::CreateDirectory((Join-Path $stage '.metadata')) | Out-Null
        [IO.File]::Copy((Join-Path $PSScriptRoot $meta), (Join-Path $stage $meta))
        [IO.Directory]::Move($stage, $target)
    }
    foreach ($relative in $relativePaths) { Write-Output ("Installed {0} keys: {1}" -f $counts[$relative], $relative) }
    Write-Output "Installed $($keys.Count) localization keys in $target"
} finally {
    if ((Split-Path $stage -Leaf) -match '^[0-9a-f-]{36}$' -and (Test-Path -LiteralPath $stage)) {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
}
