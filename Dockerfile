FROM nginx:stable-alpine
COPY --chmod=644 nginx.conf /etc/nginx/nginx.conf
COPY --chmod=755 site/ /srv/demo/
USER 101:101
EXPOSE 8080
ENTRYPOINT ["nginx", "-g", "daemon off;"]
