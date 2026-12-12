# TCP sockets in LISTEN state with the owning program. Output: up to 7 rows + hint.
ss -H -ltnp 2>/dev/null \
  | awk '{n=split($4,a,":"); split($NF,b,"\""); p=(b[2]=="" ? "-" : b[2])
          printf "%-7s %s\n", a[n], p}' \
  | sort -n -u | head -n 7
[ "$(id -u)" -eq 0 ] || echo "(not root: program names hidden)"
