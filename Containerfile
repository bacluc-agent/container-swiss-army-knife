FROM debian:13.8@sha256:3cda3ca472ce45507a5109c6a3907093e24d9ae67d55954c9a07a45665dafba2

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      atop \
      bash-completion \
      bind9-dnsutils \
      bind9-host \
      bpftool \
      ca-certificates \
      conntrack \
      curl \
      dirmngr \
      dsniff \
      gnupg \
      groff-base \
      htop \
      httping \
      inetutils-telnet \
      iproute2 \
      iptables \
      iputils-ping \
      jq \
      lsof \
      man-db \
      manpages \
      mtr-tiny \
      ncat \
      net-tools \
      nftables \
      openssl \
      pcp \
      perl \
      procps \
      psmisc \
      python3 \
      python3-pcp \
      screen \
      sqv \
      strace \
      tar \
      tcpdump \
      telnet \
      termshark \
      traceroute \
      tshark \
      vim \
      wget \
      xdp-tools \
      xxd \
 && cd /var/lib/pcp/pmns && ./Rebuild \
 && apt-get clean

# renovate: datasource=github-releases depName=kubernetes-sigs/cri-tools
ARG CRICTL_VERSION=1.31.1
ARG TARGETARCH
RUN curl -fsSL \
      "https://github.com/kubernetes-sigs/cri-tools/releases/download/v${CRICTL_VERSION}/crictl-v${CRICTL_VERSION}-linux-${TARGETARCH}.tar.gz" \
      -o /tmp/crictl.tar.gz \
 && tar -xzf /tmp/crictl.tar.gz -C /usr/local/bin crictl \
 && rm /tmp/crictl.tar.gz

# doks-debug parity: plain bash, no entrypoint.
CMD ["/bin/bash"]
