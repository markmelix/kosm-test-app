FROM busybox:1.37.0

RUN mkdir -p /www && chmod 0755 /www
COPY --chmod=0644 index.html /www/index.html

USER 65532:65532
EXPOSE 8080
CMD ["httpd", "-f", "-vv", "-p", "8080", "-h", "/www"]
