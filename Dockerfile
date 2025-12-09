FROM ubuntu:22.04

LABEL maintainer="AJITH SELVAM N"

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
    # Port Scanning & Network Analysis
    nmap \
    masscan \
    netcat \
    tcpdump \
    wireshark-common \
    # Network Utilities
    net-tools \
    iputils-ping \
    traceroute \
    dnsutils \
    whois \
    iproute2 \
    # HTTP/Web Tools
    curl \
    wget \
    httping \
    # Security
    nikto \
    sqlmap \
    hydra \
    john \
    hashcat \
    aircrack-ng \
    # Basics
    git \
    vim \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root

CMD ["bash"]
