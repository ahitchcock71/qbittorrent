#!/bin/bash

/usr/sbin/smbd --foreground --no-process-group &

/usr/bin/qbittorrent-nox << EOF
Y
EOF

