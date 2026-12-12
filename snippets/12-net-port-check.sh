# TCP probe of a port on the connection host, 3s cap. Output: 1 line, OPEN or CLOSED.
H='{{{ HOST }}}'; P=22
timeout 3 bash -c "</dev/tcp/$H/$P" 2>/dev/null \
  && printf "OPEN   %s:%s\n" "$H" "$P" \
  || printf "CLOSED %s:%s\n" "$H" "$P"
