$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$exports = Get-Content csemu.def | Select-Object -Skip 2 | ForEach-Object { '/export:' + $_.Trim() }
zig cc -target x86-windows-gnu -c blank.c -o blank.obj
if ($LASTEXITCODE) { throw 'Compile failed' }
zig lld-link /dll /noentry /machine:x86 /nodefaultlib /out:csemu.dll blank.obj @exports
if ($LASTEXITCODE) { throw 'Link failed' }
