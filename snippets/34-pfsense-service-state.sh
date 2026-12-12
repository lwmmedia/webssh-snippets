# Up/down state of core pfSense daemons. Output: 1 aligned line per daemon.
sh <<EOF
for s in unbound dhcp openvpn ntpd sshd; do
  case "\$s" in
    dhcp) re='dhcpd|kea-dhcp4' ;;
    *)    re="\$s" ;;
  esac
  if pgrep -q "\$re" 2>/dev/null; then st=up; else st=down; fi
  printf "%-9s %s\n" "\$s" "\$st"
done
EOF
