## Repo structure 
```
it-support-diagnostics/
├── windows/
│   └── diag.ps1
├── linux/
│   └── diag.sh
├── .gitignore
└── README.md
```

## Idea for this project: Collecting basic system information using a single script:
```
    System Information,
    Network Information,
    Disk Space Information,
    Service Status Check,
    Output of results to the terminal,
    Saving results to a file with the date (report-2026-12.26.txt).
```

## Windows script:
```
Hostname       : NONAME
Username       : noname
OS             : Microsoft Windows 11 Pro
Version        : 10.0.20000
LastBootUpTime : 27.12.2026 22:32:16
Uptime         : 0 days, 1 hours, 7 minutes

Interface                  IPAddress   MacAddress       
---------                  ---------   ----------       
vEthernet (Default Switch) 00.00.00    00-00-00-00-00-00
Ethernet                               00-00-00-00-00-00
vEthernet (Bridge)         192.168.0.3 00-00-00-00-00-00


Ping_8_8_8_8    : OK
Ping_google_com : OK
DNS_Resolve     : 00.00.00.00, 00.00.00.00, 00.00.00.00, 00.00.00.00, 00.00.00.00

Name  UsedGB FreeGB
----  ------ ------
C    1159,98  702,3
D     121,19 102,25
E     235,59 695,79


Name      DisplayName                                       Status StartType
----      -----------                                       ------ ---------
W32Time   Windows Time Service                             Stopped    Manual
WinDefend AnitVirus Microsoft Defender                     Stopped  Disabled
wuauserv  Update Center Windows                            Stopped    Manual
Dhcp      DHCP-client                                      Running Automatic
Dnscache  DNS-client                                       Running Automatic
Spooler   Print Manager                                    Running Automatic
```

## Linux Script:
```
System Information:
Hostname : NoName
Username : NoName
OS Name  : Ubuntu 26.04.1 LTS
Kernel   : 6.18.54.1-microsoft-standard-WSL2
Lastboot : 2026-12-29 11:19:10
Uptime   : up 22 minutes

Network Connectivity Check:
Ping to 8.8.8.8: OK
Ping to google.com: OK

Disk Space Information:
Filesystem      Size  Used Avail Use% Mounted on
none            7.8G     0  7.8G   0% /usr/lib/modules/6.18.54.1-microsoft-standard-WSL2
/dev/sdb         97M   97M     0 100% /usr/lib/linux-tools/6.18.54.1-microsoft-standard-WSL2
drivers         1.9T  1.4T  525G  72% /usr/lib/wsl/drivers
/dev/sdd       1007G  1.9G  954G   1% /
none            7.8G     0  7.8G   0% /usr/lib/wsl/lib
rootfs          7.8G  3.4M  7.8G   1% /init
none            7.8G   80K  7.8G   1% /mnt/wslg/versions.txt
none            7.8G   80K  7.8G   1% /mnt/wslg/doc
C:\             1.9T  1.4T  525G  72% /mnt/c
D:\             224G  122G  103G  55% /mnt/d
E:\             932G  236G  696G  26% /mnt/e

Service Status Check:
ssh: Inactive
cron: Active
nginx: Inactive
mysql: Inactive
docker: Inactive

Report saved to: report-2026-12-29.txt
```