# Resolve a name with the system resolver. Output: up to 5 unique A records.
N=example.com
r="$(getent ahostsv4 "$N" | awk '{print $1}' | sort -u | head -n 5)"
if [ -n "$r" ]; then printf '%s\n' "$r"; else echo "no answer for $N"; fi
