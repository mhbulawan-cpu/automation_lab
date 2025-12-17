$LogDir = "C:\Logs"
$LogFile = "C:\Logs\CPU_Usage.txt"

if (!(Test-Path $LogDir)) {
    New-Item -ItemType Directory -Path $LogDir
}

while ($true) {
    $Time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $CPU = (Get-Counter '\Processor(_Total)\% Processor Time').CounterSamples.CookedValue
    "$Time - CPU Usage: $CPU%" | Out-File -Append $LogFile
    Start-Sleep -Seconds 5
}
