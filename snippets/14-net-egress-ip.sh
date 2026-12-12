# Public IP seen from outside, 3 sources, 3s each. Output: 1 line, address or "no egress".
for u in https://api.ipify.org https://icanhazip.com https://ifconfig.me/ip; do
  ip="$(curl -fsS --max-time 3 "$u" 2>/dev/null | tr -d '[:space:]')"
  case "$ip" in
    *[!0-9a-fA-F.:]*|'') continue ;;
  esac
  printf "egress %s\n" "$ip"; exit 0
done
echo "no egress"
