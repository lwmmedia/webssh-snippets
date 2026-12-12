# Reachability and latency to H. Output: 2 lines, loss and min/avg/max ms.
# Set H first or replace HOST below.
H="${H:-HOST}"
timeout 5 ping -c 4 -W 2 "$H" 2>/dev/null | tail -n 2
