#!/bin/bash
# Dumps all databases to object storage on start and then once a day.
# Old backups are removed by the bucket's lifecycle rule, not by this script.
set -uo pipefail

: "${S3_BUCKET:?}" "${RCLONE_CONFIG_S3_ENDPOINT:?}"

while true; do
  name="$(date -u +%Y%m%dT%H%M%SZ).sql.gz"
  file="/tmp/$name"

  # Upload only after the dump has finished, so a partial dump is never stored.
  if mariadb-dump -h mariadb -u backup --all-databases --single-transaction --routines --events \
      --master-data=2 | gzip > "$file" \
    && rclone copyto "$file" "s3:$S3_BUCKET/$name"; then
    echo "backup ok: $name ($(wc -c < "$file") bytes)"
    delay=86400
  else
    echo "backup FAILED: $name, retrying in 1 hour" >&2
    delay=3600
  fi

  rm -f "$file"
  sleep "$delay"
done
