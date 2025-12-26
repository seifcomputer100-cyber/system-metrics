FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    bash \
    procps \
    coreutils \
    util-linux \
    lm-sensors \
    pciutils \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY system-metrics.sh .

RUN chmod +x system-metrics.sh

CMD ["./system-metrics.sh"]
