FROM scratch AS release
ADD --checksum=sha256:aa906e9dea3ddd96eb562e316529d34c120407f588d8f0498be115b18defd2ec https://dl.grafana.com/oss/release/grafana-12.3.11.linux-amd64.tar.gz /grafana.tgz
FROM debian:bookworm-slim@sha256:8fc23199a66929a35c183c2592c022cd5a99f07fd512fc0e1b9cee4b7329fe2c
WORKDIR /usr/share/grafana
RUN --mount=type=bind,from=release,source=/,target=/opt/release tar -xzf /opt/release/grafana.tgz --strip-components=1 --no-same-owner && bin/grafana -v
COPY --chmod=555 start /start
COPY --chmod=555 demo/ /demo/
USER 10001:10001
ENV GOMAXPROCS=1 GOMEMLIMIT=12MiB
EXPOSE 8080
ENTRYPOINT ["/start", "grafana"]
