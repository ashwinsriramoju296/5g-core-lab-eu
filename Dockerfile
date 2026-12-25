# core-lab-eu deploy wrapper. Does not rebuild the core; it packages a
# ready runtime and the lab entrypoint so the stack starts the same way every time.
FROM ubuntu:24.04
LABEL eu.brand="core-lab-eu" eu.upstream="free5gc/free5gc" eu.licence="Apache-2.0"
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates git make gcc libsctp-dev lksctp-tools iproute2 iptables \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/core-lab
COPY LICENSE /opt/core-lab/LICENSE
COPY . /opt/core-lab/upstream
RUN test -f /opt/core-lab/upstream/README.md
CMD ["bash", "-lc", "echo core-lab-eu: set BIN and CONFIG then run the NFs; see upstream README"]
