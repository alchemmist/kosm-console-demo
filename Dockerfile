FROM grafana/loki:3.5.12@sha256:c2a6860c2f94ecc98fffce7c10e6c8b350cf25e2ea3daa255dff27d7c6a4dffc
COPY --chmod=555 start /start
COPY --chmod=555 demo/ /demo/
USER 10001:10001
ENV GOMAXPROCS=1 GOMEMLIMIT=12MiB
EXPOSE 8080
ENTRYPOINT ["/start", "loki"]
