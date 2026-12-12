# Monitored gateway health. Output: 1 header plus 1 row per gateway (max 5): name/RTT/loss/status.
pfSsh.php playback gatewaystatus 2>/dev/null \
  | awk 'NR==1 {printf "%-10s %9s %6s %s\n", "gateway", "rtt", "loss", "status"; next}
         NF>=7 {printf "%-10.10s %9s %6s %s\n", $1, $4, $6, $7}' \
  | head -n 6
