# Reachability and latency to the connection host. Output: 2 lines, loss and min/avg/max ms.
H='{{{ HOST }}}'
timeout 5 ping -c 4 -W 2 "$H" 2>/dev/null | tail -n 2
