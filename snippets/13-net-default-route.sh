# Default gateway plus global IPv4 addresses. Output: 1 gateway line, up to 4 addrs.
ip route show default | awk '{g="-"; d="-"
  for (i=1; i<NF; i++) { if ($i=="via") g=$(i+1); if ($i=="dev") d=$(i+1) }
  printf "gw %-16s dev %s\n", g, d}'
ip -4 -o addr show scope global | awk '{printf "%-8s %s\n", $2, $4}' | head -n 4
