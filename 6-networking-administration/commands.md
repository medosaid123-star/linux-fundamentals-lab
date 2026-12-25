# Networking & System Administration

## System Information
```bash
hostname          # computer name
uname -a          # kernel and system info
uptime            # running time
free -h           # memory usage
df -h             # disk usage
```

## Network Configuration
```bash
ip a              # IP addresses and interfaces
ifconfig          # older alternative
ip route          # routing table and gateway
cat /etc/resolv.conf   # DNS servers
```

## Connectivity
```bash
ping -c 4 localhost     # test the local network stack
ping -c 4 8.8.8.8       # test internet connection
ping -c 4 google.com    # test DNS resolution
ss -tuln                # listening ports
```

## Server Basics
```bash
python3 -m http.server 8000 --bind 127.0.0.1   # local web server (Ctrl+C to stop)
curl http://localhost:8000                     # run in a second terminal
ssh user@host                                  # remote login
```

## Processes & Services
```bash
ps aux                       # running processes
kill PID                     # stop a process
systemctl status ssh         # service status
sudo systemctl start ssh     # start a service
sudo systemctl stop ssh      # stop a service
```

## Package Management
```bash
sudo apt update              # refresh package list
sudo apt install tree        # install a package
sudo dpkg -i package.deb     # install a .deb file
```