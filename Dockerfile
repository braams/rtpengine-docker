FROM debian:bookworm-slim AS builder

ARG RTPENGINE_RELEASE=13.5

ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN set -ex \
	&& apt-get update \
	&& apt-get install -y --no-install-recommends \
	wget ca-certificates

# Add repository and install RTPEngine
RUN set -ex \
	&& wget -q https://rtpengine.dfx.at/latest/pool/main/r/rtpengine-dfx-repo-keyring/rtpengine-dfx-repo-keyring_1.0_all.deb \
	&& dpkg -i rtpengine-dfx-repo-keyring_1.0_all.deb \
	&& echo "deb [signed-by=/usr/share/keyrings/dfx.at-rtpengine-archive-keyring.gpg] https://rtpengine.dfx.at/${RTPENGINE_RELEASE} bookworm main" > /etc/apt/sources.list.d/rtpengine.list \
	&& apt-get update \
 	&& apt-get install -y --no-install-recommends rtpengine

RUN apt-get clean && rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/bin/rtpengine", "-f", "--config-file=/etc/rtpengine/rtpengine.conf"]
