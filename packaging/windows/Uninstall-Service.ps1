$ErrorActionPreference = 'Stop'
$principal = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { throw 'Run PowerShell as administrator.' }
$name = 'LunariaSmartDisplay'
$exe = Join-Path (Join-Path $env:ProgramFiles 'LunariaSmartDisplay') 'Lunaria.exe'
$service = Get-CimInstance Win32_Service -Filter "Name='$name'" -ErrorAction Stop
if (-not $service) { Write-Host 'Lunaria service is not installed.'; exit 0 }
if (-not $service.PathName.StartsWith(('"'+$exe+'"'),[StringComparison]::OrdinalIgnoreCase)) { throw 'Service path does not match Lunaria package; no changes made.' }
Stop-Service -Name $name -ErrorAction Stop
& sc.exe delete $name
if ($LASTEXITCODE -ne 0) { throw "Delete service failed: $LASTEXITCODE" }
Remove-Item -LiteralPath $exe -ErrorAction Stop
Write-Host 'Lunaria service removed; browser data retained.'
