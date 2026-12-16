param([string]$Preset)
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
if (Test-Path -LiteralPath 'bin\csbtw.exe') { Set-Location -LiteralPath bin }
if (Get-Process dmcr,csbtw -ErrorAction SilentlyContinue) { throw 'Close the games before changing speed.' }
if (!(Test-Path dmcr.exe -PathType Leaf) -or !(Test-Path mode.dat -PathType Leaf)) { throw 'Place Speed.cmd and speed.ps1 next to dmcr.exe and mode.dat.' }
if (!$Preset) {
    Write-Host 'Single player - native Slow Mode'
    Write-Host '1 = mild    2 = medium    3 = slower    0 = restore original speed'
    $Preset = Read-Host 'Choose 1, 2, 3 or 0'
}
if ($Preset -notin '0','1','2','3') { throw 'Invalid choice. No changes made.' }
function Read-GameSettings([string]$File) {
    $raw = [IO.File]::ReadAllText($File,[Text.Encoding]::ASCII)
    if ($raw -notmatch '\A[ \t]*(?:[0-9]+[ \t]+){8}[01][ \t]+[0-9]+\s*\z') {
        throw "Unknown settings format in $File. No changes made."
    }
    return $raw
}
$path = (Get-Item mode.dat).FullName
$backup = "$path.speed-original"
$raw = Read-GameSettings $path
$fields = [regex]::Matches($raw,'[0-9]+')
if ($Preset -eq '0') {
    if (!(Test-Path -LiteralPath $backup)) { throw 'No speed backup found.' }
    $saved = [regex]::Matches((Read-GameSettings $backup),'[0-9]+')
    $mode = $saved[8].Value
    $delay = $saved[6].Value
} else {
    $mode = '0'
    $delay = @('','20','35','50')[[int]$Preset]
    if ([int]$fields[6].Value -gt [int]$delay -and $fields[8].Value -eq '0' -and !(Test-Path -LiteralPath $backup)) {
        throw 'Your current Slow Mode setting is already slower. Choose a stronger preset or use Game Speed in Options.'
    }
    if (!(Test-Path -LiteralPath $backup)) { [IO.File]::Copy($path,$backup) }
    else { $null = Read-GameSettings $backup }
}
$result = $raw.Remove($fields[8].Index,$fields[8].Length).Insert($fields[8].Index,$mode)
$result = $result.Remove($fields[6].Index,$fields[6].Length).Insert($fields[6].Index,$delay)
if ($result -cne $raw) {
    $tmp = "$path.$([guid]::NewGuid()).tmp"
    try {
        [IO.File]::WriteAllText($tmp,$result,[Text.Encoding]::ASCII)
        [IO.File]::Replace($tmp,$path,"$path.speed-previous")
    } finally {
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp }
    }
}
if ($Preset -eq '0') {
    Remove-Item -LiteralPath $backup
    Write-Host 'Original speed restored.'
} else { Write-Host "Applied Slow Mode preset $Preset. Use 0 to restore." }
