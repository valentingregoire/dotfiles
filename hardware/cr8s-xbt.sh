#!/bin/bash

CR8S_XBT_MAC="F4:4E:FD:0C:0B:68"
CR8S_XBT_NAME="CR8S-XBT"

/usr/bin/expect <<EOF
spawn bluetoothctl
expect "Agent registered"
send -- "remove $CR8S_XBT_MAC\r"
expect "Device has been removed"
send -- "scan on\r"
expect "Discovery started"
expect "\[NEW\] Device $CR8S_XBT_MAC $CR8S_XBT_NAME"
send -- "connect $CR8S_XBT_MAC\r"
expect "Request confirmation"
# expect "Confirm passkey 417982 (yes/no)"
send -- "yes\r"
expect "Connection successful"
send -- "exit\r"
expect eof
EOF

echo "$CR8S_XBT_MAC $CR8S_XBT_NAME connected"
