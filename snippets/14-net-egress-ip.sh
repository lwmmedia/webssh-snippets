# Public IP seen from outside, 5s cap. Output: 1 line, the address or "no egress".
if ip="$(curl -fsS --max-time 5 https://api.ipify.org 2>/dev/null)" &&
   [ -n "$ip" ]; then
  printf "egress %s\n" "$ip"
else
  echo "no egress"
fi
