# Runs once, when the data volume is empty. The image's entrypoint sources this
# file and provides docker_process_sql.
# 172.16.0.0/12 is the range Docker assigns to its networks by default, so the
# account stays unusable from public and Tailscale addresses.
docker_process_sql <<SQL
CREATE USER 'backup'@'172.16.0.0/12' IDENTIFIED BY '${MYSQL_BACKUP_PASSWORD}';
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, PROCESS, RELOAD, REPLICATION CLIENT
  ON *.* TO 'backup'@'172.16.0.0/12';
SQL
