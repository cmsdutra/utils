#requires -Version 5.1

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$pluginRoot = Join-Path $PSScriptRoot 'utils'
$manifestPath = Join-Path $pluginRoot 'plugin.json'
$manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding utf8 | ConvertFrom-Json
if ($manifest.name -cnotmatch '^[a-z0-9][a-z0-9.-]*$' -or
    $manifest.version -cnotmatch '^\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?(?:\+[0-9A-Za-z.-]+)?$') {
    throw 'Verifique o nome e a versao em plugin.json.'
}

$dist = [IO.Directory]::CreateDirectory((Join-Path $pluginRoot 'dist')).FullName
$destination = Join-Path $dist "$($manifest.name)-$($manifest.version).zip"
$temporary = Join-Path $dist "$([guid]::NewGuid()).zip.tmp"
$files = @(
    Get-Item -LiteralPath $manifestPath
    Get-ChildItem -LiteralPath (Join-Path $pluginRoot 'assets'), (Join-Path $pluginRoot 'skills') -File -Recurse |
        Sort-Object FullName
)

try {
    $archive = [IO.Compression.ZipFile]::Open($temporary, [IO.Compression.ZipArchiveMode]::Create)
    try {
        foreach ($file in $files) {
            $entry = $file.FullName.Substring($pluginRoot.Length + 1).Replace('\', '/')
            [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $archive, $file.FullName, $entry, [IO.Compression.CompressionLevel]::Optimal
            )
        }
    } finally {
        $archive.Dispose()
    }

    Move-Item -LiteralPath $temporary -Destination $destination -Force
    Write-Output $destination
} finally {
    [IO.File]::Delete($temporary)
}
