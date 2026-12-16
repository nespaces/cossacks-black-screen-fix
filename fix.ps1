param([string]$GameDir = $PSScriptRoot, [switch]$Restore)
$ErrorActionPreference = 'Stop'
$env:PSModulePath = "$PSHOME\Modules;$env:ProgramFiles\WindowsPowerShell\Modules"
Set-Location -LiteralPath $GameDir
if ((Test-Path -LiteralPath 'bin\csbtw.exe' -PathType Leaf) -or
    (Test-Path -LiteralPath 'csbtw.exe' -PathType Leaf)) {
    throw 'Steam Back to War uses csemu.dll. This mdraw.dll installer does not support it. No changes made. See README.'
}
if (!(Test-Path -LiteralPath dmcr.exe -PathType Leaf)) { throw 'Choose the game folder containing dmcr.exe.' }
if (Get-Process dmcr,csbtw -ErrorAction SilentlyContinue) { throw 'Close all DMCR games first.' }
$hash = '85E0F7D530DFDA134793A57CB3E76B0287DCC96892EE57162DD68F47283B03A9'
$backup = 'mdraw.dll.original'
if ($Restore) {
    if (!(Test-Path $backup -PathType Leaf) -or (Get-FileHash mdraw.dll).Hash -ne $hash) {
        throw 'Backup missing or installed DLL changed. Check files manually.'
    }
    if (Test-Path ddraw.ini) {
        Rename-Item ddraw.ini ("ddraw.ini.saved-" + [guid]::NewGuid())
    }
    Copy-Item $backup mdraw.dll -Force
    if ((Get-FileHash mdraw.dll).Hash -ne (Get-FileHash $backup).Hash) { throw 'Restore verification failed.' }
    Remove-Item -LiteralPath $backup
    Write-Host 'Original mdraw.dll restored.'
    return
}
foreach ($file in @($backup,'ddraw.dll','ddraw.ini','mdraw.ini')) {
    if (Test-Path -LiteralPath $file) { throw "Found $file. Already patched or another wrapper installed. No changes made." }
}
if (!(Test-Path mdraw.dll -PathType Leaf) -or (Get-FileHash mdraw.dll).Hash -eq $hash) {
    throw 'Expected an original mdraw.dll. See README.'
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
    $ini = $ini.Replace('[DMCR]', "[DMCR]`r`nwindowed=true`r`nfullscreen=true`r`nmaintas=true")
    Rename-Item mdraw.dll $backup
    try {
        Copy-Item -LiteralPath $dll -Destination mdraw.dll
        Set-Content -LiteralPath ddraw.ini -Value $ini -Encoding ASCII
    } catch {
        Copy-Item $backup mdraw.dll -Force
        throw
    }
    Write-Host 'Installed. Launch the game as usual.'
} finally {
    Remove-Item -LiteralPath $temp -Recurse -Force
}

