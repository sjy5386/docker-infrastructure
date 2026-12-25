#!/bin/bash
# Replaces the bucket's lifecycle rules with lifecycle.xml, then prints the result.
# Run it once, and again after editing the rules and rebuilding:
#   docker compose exec backup lifecycle.sh
set -euo pipefail

: "${S3_BUCKET:?}" "${RCLONE_CONFIG_S3_ENDPOINT:?}"

host="${RCLONE_CONFIG_S3_ENDPOINT#*://}"
host="${host%/}"
options=(
  --access_key="$RCLONE_CONFIG_S3_ACCESS_KEY_ID"
  --secret_key="$RCLONE_CONFIG_S3_SECRET_ACCESS_KEY"
  --region="$RCLONE_CONFIG_S3_REGION"
  --host="$host"
  --host-bucket="$host" # path-style, like rclone
)
if [[ "$RCLONE_CONFIG_S3_ENDPOINT" == http://* ]]; then
  options+=(--no-ssl)
fi

s3cmd "${options[@]}" setlifecycle /usr/local/bin/lifecycle.xml "s3://$S3_BUCKET"
s3cmd "${options[@]}" getlifecycle "s3://$S3_BUCKET"
