FROM docker.io/library/debian:trixie-slim

RUN unset http_proxy https_proxy all_proxy && \
	apt update && apt install -y --no-install-recommends \
	openjdk-25-jre-headless \
	sudo \
	curl

EXPOSE 25565

COPY --chmod=755 ./entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
