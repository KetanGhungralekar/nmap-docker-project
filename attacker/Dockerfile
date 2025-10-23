FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends nmap ca-certificates bash \
    && update-ca-certificates \
    && rm -rf /var/lib/apt/lists/*

ENV NMAPDIR=/usr/share/nmap

WORKDIR /root

CMD ["sleep", "infinity"]


