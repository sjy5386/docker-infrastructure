ARG MYSQL_VERSION=8.4

FROM rclone/rclone:1 AS rclone

FROM mysql:${MYSQL_VERSION}
RUN microdnf install -y python3-pip \
  && pip3 install --no-cache-dir s3cmd \
  && microdnf clean all
COPY --from=rclone /usr/local/bin/rclone /usr/local/bin/rclone
COPY backup.sh lifecycle.sh lifecycle.xml /usr/local/bin/
ENTRYPOINT ["bash", "/usr/local/bin/backup.sh"]
