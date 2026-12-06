param([string]$GamePath)
$ErrorActionPreference = 'Stop'
if (-not $GamePath) { $GamePath = Read-Host 'Enter the full path to your GTA V Legacy folder (without quotes)' }
$GamePath = (Resolve-Path -LiteralPath $GamePath.Trim('"')).ProviderPath
$sdk = Join-Path $GamePath 'SDK\RagePluginHookSDK.dll'
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if (!(Test-Path -LiteralPath (Join-Path $GamePath 'GTA5.exe') -PathType Leaf)) { throw 'GTA5.exe not found. Select GTA V Legacy.' }
if (!(Test-Path -LiteralPath $sdk -PathType Leaf)) { throw 'RAGE SDK not found at SDK\RagePluginHookSDK.dll.' }
if (!(Test-Path -LiteralPath $csc -PathType Leaf)) { throw '.NET Framework C# compiler not found.' }
$source = Join-Path $PSScriptRoot 'LCPPMapFix04.cs'
$target = Join-Path $PSScriptRoot 'LCPPMapFix04.dll'
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('LCPPMapFix-' + [Guid]::NewGuid().ToString('N') + '.cs')
try {
    $code = [IO.File]::ReadAllText($source)
    $code = $code.Replace('__WORLDTRAVEL_LOG_PATH__', (Join-Path $GamePath 'WorldTravel.log').Replace('"','""'))
    [IO.File]::WriteAllText($tmp, $code, [Text.UTF8Encoding]::new($true))
    & $csc /nologo /target:library /platform:x64 "/reference:$sdk" "/out:$target" $tmp
    if ($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath $target -PathType Leaf)) { throw 'Compilation failed.' }
    Write-Host "BUILD SUCCESS: $target" -ForegroundColor Green
    Write-Host 'Close the game, copy the DLL into its Plugins folder and enable it in RPH settings.'
} finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force } }
