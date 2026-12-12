# Reachability and latency to one host. Output: 2 lines, loss and min/avg/max ms.
timeout 5 ping -c 4 -W 2 192.0.2.10 2>/dev/null | tail -n 2
