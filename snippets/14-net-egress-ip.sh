# Public IP seen from outside, 3 sources, 3s each. Output: 1 line, address or "no egress".
eg=""
for u in https://api.ipify.org https://icanhazip.com https://ifconfig.me/ip; do
  ip="$(curl -fsS --max-time 3 "$u" 2>/dev/null | tr -d '[:space:]')"
  case "$ip" in
    *[!0-9a-fA-F.:]*|'') continue ;;
  esac
  eg="$ip"; break
done
if [ -n "$eg" ]; then printf "egress %s\n" "$eg"; else echo "no egress"; fi
