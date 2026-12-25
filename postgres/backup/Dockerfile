ARG POSTGRES_VERSION=18

FROM rclone/rclone:1 AS rclone

FROM postgres:${POSTGRES_VERSION}
RUN apt-get update \
  && apt-get install -y --no-install-recommends s3cmd \
  && rm -rf /var/lib/apt/lists/*
COPY --from=rclone /usr/local/bin/rclone /usr/local/bin/rclone
COPY backup.sh /usr/local/bin/
COPY --from=mysql-backup lifecycle.sh lifecycle.xml /usr/local/bin/
ENTRYPOINT ["bash", "/usr/local/bin/backup.sh"]
