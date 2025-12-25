# Example docker run command
docker run -d --name qbittorrent -p 8080:8080 -p 445:445 -p 139:139 -t kirriemuir9/qbittorrent-server:latest
docker exec --user root -it qbittorrent /bin/bash

docker run -d --name qbittorrent -p 8080:8080 -p 445:445 -p 139:139 -v /opt/torrent_downloads:/opt/torrent_downloads -t kirriemuir9/qbittorrent-server:latest

docker run -d --name qbittorrent -p 8080:8080 -p 445:445 -p 50100:50100 -p 50100:50100/udp -p 139:139 -v /opt/torrent_downloads:/opt/torrent_downloads -t kirriemuir9/qbittorrent-server:latest

