LUNARIA SMART DISPLAY 11.0.0 — WINDOWS x64
Copyright 2026 Luis Manuel Fajardo Rivera / Lunaria Studio.
No Python, Node, Nginx, or additional runtime installation required.

Portable: extract this ZIP, open Run-Lunaria.cmd or run Lunaria.exe.
Open http://127.0.0.1:8787/ in a browser. Keep its console open.
To change port, run Lunaria.exe --listen 127.0.0.1:8790.

Automatic service (administrator):
  Open Windows PowerShell as administrator in the extracted folder.
  .\Install-Service.ps1
  Get-Service LunariaSmartDisplay
  .\Uninstall-Service.ps1

If execution policy permits only signed scripts, inspect these scripts and use
Unblock-File on the downloaded scripts only after checking their provenance
and package checksum; do not change machine-wide execution settings.
The service uses the LocalService identity. Default binding is loopback.
The optional LAN binding does not alter firewall rules:
  .\Install-Service.ps1 -Listen 0.0.0.0:8787
For Internet access, put a TLS reverse proxy in front. Do not expose a port
without considering your network's security. Browser-local preferences are
separate per origin. Echo alarms require Alexa's native alarms for reliability.

See LICENSE, LICENSES.md and THIRD_PARTY_NOTICES.md.
