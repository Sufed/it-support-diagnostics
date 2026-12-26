# Powershell: сбор базовой инфы о системе и сети

# Версия OC и время работы, 
# IP-адрес, MAC-адрес, имя хоста, имя пользователя,
# свободное место на дисках и загрузка RAM памяти,
# проверка DNS и доступность сети (ping 8.8.8.8/google.com),
# статус ключевых служб Windows, 
# вывод результата в терминал и сохранение в текстовый файл с датой, report-2026-12.26.txt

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
} | Format-List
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