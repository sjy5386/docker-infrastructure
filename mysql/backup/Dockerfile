ARG MYSQL_VERSION=8.4

FROM rclone/rclone:1 AS rclone

FROM mysql:${MYSQL_VERSION}
COPY --from=rclone /usr/local/bin/rclone /usr/local/bin/rclone
COPY backup.sh /usr/local/bin/backup.sh
ENTRYPOINT ["bash", "/usr/local/bin/backup.sh"]
