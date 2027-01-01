FROM grafana/grafana:12.3.11@sha256:b6663cf3664f6452cc15bdf2f9e9c2822e6caa6bab85dabeace35cb735669f99
COPY --chmod=555 start /start
COPY --chmod=555 demo/ /demo/
USER 10001:10001
ENV GOMAXPROCS=1 GOMEMLIMIT=12MiB
EXPOSE 8080
ENTRYPOINT ["/start", "grafana"]
