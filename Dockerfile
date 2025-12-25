FROM centos:7

EXPOSE 8080

# QBittorrent Install
#RUN yum -y install https://dl.fedoraproject.org/pub/epel/epel-release-latest-7.noarch.rpm

COPY epel.repo /etc/yum.repos.d/epel.repo

RUN yum -y install qbittorrent-nox.x86_64

RUN mkdir /opt/qbittorrent

COPY qbittorrent_entrypoint.sh /opt/qbittorrent/qbittorrent_entrypoint.sh
RUN chmod +x /opt/qbittorrent/qbittorrent_entrypoint.sh

COPY qBittorrent.conf /root/.config/qBittorrent/qBittorrent.conf

ENTRYPOINT ["/opt/qbittorrent/qbittorrent_entrypoint.sh"]

