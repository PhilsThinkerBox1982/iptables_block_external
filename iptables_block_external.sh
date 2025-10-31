#!/data/data/com.termux/files/usr/bin/bash

echo "🛡️ Activating firewall: blocking all external ports..."

# Flush existing rules
iptables -w -F

# Default policy: drop all incoming traffic
iptables -w -P INPUT DROP
iptables -w -P FORWARD DROP
iptables -w -P OUTPUT ACCEPT

# Allow loopback (Termux internal traffic)
iptables -w -A INPUT -i lo -j ACCEPT

# Allow established and related connections
iptables -w -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# Optional: allow Termux SSH (if you use it)
# iptables -w -A INPUT -p tcp --dport 8022 -j ACCEPT

echo "✅ All external ports blocked. Only Termux internal traffic allowed."


#to reset firewalls remove hashes below copy and paste as command
#iptables -F
#iptables -P INPUT ACCEPT
#iptables -P FORWARD ACCEPT
#iptables -P OUTPUT ACCEPT

