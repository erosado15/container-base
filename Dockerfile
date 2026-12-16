FROM alpine:3.19
RUN apk add --no-cache bash coreutils procps curl bind-tools netcat-openbsd
WORKDIR /
COPY probe.sh /probe.sh
RUN chmod +x /probe.sh
CMD ["/probe.sh"]
