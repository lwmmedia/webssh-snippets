# Monitored gateway health, 1 header plus up to 5 rows: name, RTT, loss, status.
sh <<EOF
pfSsh.php playback gatewaystatus 2>/dev/null \
  | awk 'NR==1 {printf "%-10s %9s %6s %s\n", "gateway", "rtt", "loss", "status"; next}
         NF>=7 {printf "%-10.10s %9s %6s %s\n", \$1, \$4, \$6, \$7}' \
  | head -n 6
EOF
