#!/bin/sh
# Runs inside the scanner container against the two practice targets.
fails=0
check() {  # check "name" "expected pattern" command...
    name=$1; want=$2; shift 2
    if timeout 20 "$@" 2>&1 | grep -Eq "$want"; then echo "PASS  $name"
    else echo "FAIL  $name"; fails=$((fails + 1)); fi
}
check "open port is reported"         "^22.*OPEN"      portscan -i exposed -p 22-22
check "closed port is reported"       "^23.*CLOSED"    portscan -i exposed -p 23-23
check "SSH banner is shown"           "SSH-2.0"        portscan -i exposed -p 22-22
check "timeout of 10 is accepted"     "Open ports: 1"  portscan -i exposed -p 22-22 -e 10
check "quiet service does not hang"   "Open ports: 1"  portscan -i exposed -p 80-80
check "hardened Redis is closed"      "^6379.*CLOSED"  portscan -i hardened -p 6379-6379
echo "$fails failed"
[ "$fails" -eq 0 ]
