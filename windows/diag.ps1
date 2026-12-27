# Powershell: сбор базовой инфы о системе и сети

$date = Get-Date -Format 'yyyy-MM-dd'
# Get-Date -Format 'yyyy-MM-dd' - дает дату в формате 2026-12-27
$reportPath = Join-Path $PSScriptRoot "report-$date.txt"
# Join-Path $PSScriptRoot ... - сохраняет отчет рядом со скриптом, откуда бы ты его не запустил
Start-Transcript -Path $reportPath -Force
# Start-Transcript - сам все записывает в файл

$os = Get-CimInstance Win32_OperatingSystem
$uptime = (Get-Date) - $os.LastBootUpTime

# System Information

[PSCustomObject]@{
    # PSCustomObject собирает данные в аккуратный объект.
    Hostname       = $env:COMPUTERNAME
    Username       = $env:USERNAME
    # $env = встроенные переменные Windows
    OS             = $os.Caption
    Version        = $os.Version
    LastBootUpTime = $os.LastBootUpTime
    Uptime         = "{0} days, {1} hours, {2} minutes" -f $uptime.Days, $uptime.Hours, $uptime.Minutes
} | Format-List | Out-String | ForEach-Object { $_.Trim() }
# Format-list выводит данные в виде списка

# Network Information

Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object {
    $ip = ((Get-NetIPAddress -InterfaceIndex $_.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue).IPAddress) -join ', '
    # ErrorAction SilentlyContinue - чтобы скрипт не сыпал красными ошибками, -join ', ' склеивает адреса в одну строку
    [PSCustomObject]@{
        Interface  = $_.Name
        IPAddress  = $ip
        MacAddress = $_.MacAddress
    } 
} | Format-Table -AutoSize


# Network Connectivity Check

$pingIP = Test-Connection -ComputerName '8.8.8.8'    -Count 2 -Quiet -ErrorAction SilentlyContinue
# Count - отправляет 2 пакета, вместо 4 по умолчанию, Quiet - возвращает только True/False
$pingDomain = Test-Connection -ComputerName 'google.com' -Count 2 -Quiet -ErrorAction SilentlyContinue
$dnsResult = Resolve-DnsName -Name 'google.com' -Type A -ErrorAction SilentlyContinue
# Resolve-DnsName - проверяет, проходит ли домен, днс имя google.com, возвращает объект с IP адресами

[PSCustomObject]@{
    Ping_8_8_8_8    = if ($pingIP) { 'OK' } else { 'FAIL' }
    Ping_google_com = if ($pingDomain) { 'OK' } else { 'FAIL' }
    DNS_Resolve     = if ($dnsResult) { ($dnsResult.IPAddress -join ', ') } else { 'FAIL' }
} | Format-List | Out-String | ForEach-Object { $_.Trim() }

# Disk Space Information

Get-PSDrive -PSProvider FileSystem | Where-Object { $null -ne $_.Free } | Select-Object Name,
@{ Name = 'UsedGB'; Expression = { [math]::Round($_.Used / 1GB, 2) } },
@{ Name = 'FreeGB'; Expression = { [math]::Round($_.Free / 1GB, 2) } } | Format-Table -AutoSize

# Service Status Check

$services = @(
    'Dhcp',         # DHCP client
    'Dnscache',     # DNS client
    'W32Time',      # Windows Time
    'Spooler',      # Print Spooler
    'wuauserv',     # Windows Update
    'WinDefend'     # Windows Defender
)   

Get-service -Name $services -ErrorAction SilentlyContinue |
    Select-object Name, DisplayName, Status, StartType |
    Sort-object Status, Name | 
    Format-Table -AutoSize |
    Out-String |
    Foreach-Object { $_.Trim() }

Stop-Transcript