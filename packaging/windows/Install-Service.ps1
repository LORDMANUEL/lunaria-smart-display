# Run from an elevated Windows PowerShell. Only creates LunariaSmartDisplay.
param([string] $Listen = '127.0.0.1:8787')
$ErrorActionPreference = 'Stop'
$principal = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { throw 'Run PowerShell as administrator.' }
if ($Listen -notmatch '^(127\.0\.0\.1|0\.0\.0\.0):([0-9]{4,5})$') { throw 'Use 127.0.0.1:PORT (local) or 0.0.0.0:PORT (trusted LAN).' }
$port = [int]($Listen.Split(':')[1])
if ($port -lt 1024 -or $port -gt 65535) { throw 'Port must be 1024-65535.' }
$name = 'LunariaSmartDisplay'
if (Get-Service -Name $name -ErrorAction SilentlyContinue) { throw 'Lunaria service exists. Uninstall it first to upgrade.' }
if (Get-NetTCPConnection -State Listen -LocalPort $port -ErrorAction SilentlyContinue) { throw "Port $port is occupied. Pick another port." }
$source = Join-Path $PSScriptRoot 'Lunaria.exe'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw 'Lunaria.exe must be next to this script.' }
$target = Join-Path $env:ProgramFiles 'LunariaSmartDisplay'
$exe = Join-Path $target 'Lunaria.exe'
if (Test-Path -LiteralPath $exe) { throw 'Existing Lunaria executable detected. Remove the previous service first or rename its backup.' }
New-Item -ItemType Directory -Path $target -Force | Out-Null
Copy-Item -LiteralPath $source -Destination $exe
# LocalService has less privilege than LocalSystem. The service reads embedded files.
$binary = '"{0}" --listen {1}' -f $exe,$Listen
try {
  & sc.exe create $name binPath= $binary start= auto obj= 'NT AUTHORITY\LocalService' DisplayName= 'Lunaria Smart Display'
  if ($LASTEXITCODE -ne 0) { throw "Service creation failed: $LASTEXITCODE" }
  & sc.exe description $name 'Self-hosted Lunaria smart display (local by default).'
  Start-Service -Name $name
  (Get-Service -Name $name).WaitForStatus('Running',[TimeSpan]::FromSeconds(15))
  $response = Invoke-WebRequest -Uri "http://127.0.0.1:$port/" -UseBasicParsing -TimeoutSec 10
  if ($response.StatusCode -ne 200 -or $response.Content -notmatch 'Lunaria') { throw 'HTTP smoke test failed.' }
  Write-Host "Lunaria running: http://127.0.0.1:$port/" -ForegroundColor Green
} catch {
  if (Get-Service -Name $name -ErrorAction SilentlyContinue) {
    Stop-Service -Name $name -ErrorAction SilentlyContinue
    & sc.exe delete $name | Out-Null
  }
  if (Test-Path -LiteralPath $exe) { Remove-Item -LiteralPath $exe -ErrorAction SilentlyContinue }
  throw
}
