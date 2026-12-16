param([string]$GameDir = $PSScriptRoot, [switch]$Restore)
$ErrorActionPreference = 'Stop'
$env:PSModulePath = "$PSHOME\Modules;$env:ProgramFiles\WindowsPowerShell\Modules"
Set-Location -LiteralPath $GameDir
if (Test-Path -LiteralPath 'bin\csbtw.exe' -PathType Leaf) { Set-Location -LiteralPath bin }
$btw = Test-Path -LiteralPath csbtw.exe -PathType Leaf
if (!(Test-Path -LiteralPath dmcr.exe -PathType Leaf)) { throw 'Choose the game folder containing dmcr.exe.' }
if (Get-Process dmcr,csbtw -ErrorAction SilentlyContinue) { throw 'Close all DMCR games first.' }
$hash = '85E0F7D530DFDA134793A57CB3E76B0287DCC96892EE57162DD68F47283B03A9'
$target = 'mdraw.dll'
$expected = $hash
$full = 'true'
if ($btw) {
    $target = 'csemu.dll'
    $full = 'false'
    $expected = '36B16DADC347DE280F49DAF1310AE5F58AA2AB6B0962A04CB9B618464673F9BC'
    $original = '45A032B08B484B95AECC9E9E438A310B427E0082E14B31D5F2E8410F68F177A7'
    $bridge = Join-Path $PSScriptRoot 'btw-bridge.dll'
}
$backup = "$target.original"
if ($Restore) {
    if (!(Test-Path $backup -PathType Leaf) -or (Get-FileHash $target).Hash -ne $expected) {
        throw 'Backup missing or installed DLL changed. Check files manually.'
    }
    if ($btw -and ((Get-FileHash $backup).Hash -ne $original -or (Get-FileHash ddraw.dll).Hash -ne $hash)) {
        throw 'Back to War backup or DirectDraw DLL changed. No changes made.'
    }
    if (Test-Path ddraw.ini) {
        Rename-Item ddraw.ini ("ddraw.ini.saved-" + [guid]::NewGuid())
    }
    Copy-Item $backup $target -Force
    if ((Get-FileHash $target).Hash -ne (Get-FileHash $backup).Hash) { throw 'Restore verification failed.' }
    if ($btw) { Remove-Item -LiteralPath ddraw.dll }
    Remove-Item -LiteralPath $backup
    Write-Host 'Original DLL restored.'
    return
}
foreach ($file in @($backup,'ddraw.dll','ddraw.ini','mdraw.ini')) {
    if (Test-Path -LiteralPath $file) { throw "Found $file. Already patched or another wrapper installed. No changes made." }
}
if (!(Test-Path $target -PathType Leaf) -or (Get-FileHash $target).Hash -eq $hash) {
    throw 'Expected the original game DLL. See README.'
}
if ($btw -and ((Get-FileHash $target).Hash -ne $original -or (Get-FileHash -LiteralPath $bridge).Hash -ne $expected)) {
    throw 'Expected Steam build 2684 and the matching btw-bridge.dll. No changes made.'
}
$temp = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $temp | Out-Null
try {
    $zip = Join-Path $temp 'cnc.zip'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/FunkyFr3sh/cnc-ddraw/releases/download/v7.1.0.0/cnc-ddraw.zip' -OutFile $zip
    if ((Get-FileHash $zip).Hash -ne '0B13AB89A64C9918189B1DADD449EF6ED3CB3B7B19CABD96D8ADBD95505BB908') { throw 'Archive checksum mismatch.' }
    Expand-Archive -LiteralPath $zip -DestinationPath $temp
    $dll = Join-Path $temp 'ddraw.dll'
    if ((Get-FileHash $dll).Hash -ne $hash) { throw 'DLL checksum mismatch.' }
    $ini = Get-Content -LiteralPath (Join-Path $temp 'ddraw.ini') -Raw
    if (!$ini.Contains('[DMCR]')) { throw 'Missing DMCR profile.' }
    $ini = $ini.Replace('[DMCR]', "[DMCR]`r`nwindowed=true`r`nfullscreen=$full`r`nmaintas=true")
    Rename-Item $target $backup
    try {
        if ($btw) {
            Copy-Item -LiteralPath $bridge -Destination $target
            Copy-Item -LiteralPath $dll -Destination ddraw.dll
        } else {
            Copy-Item -LiteralPath $dll -Destination $target
        }
        Set-Content -LiteralPath ddraw.ini -Value $ini -Encoding ASCII
    } catch {
        Copy-Item $backup $target -Force
        throw
    }
    if ($btw) { Write-Host 'Installed. Start bin\dmcr.exe directly, not csbtw.exe.' }
    else { Write-Host 'Installed. Launch the game as usual.' }
} finally {
    Remove-Item -LiteralPath $temp -Recurse -Force
}

