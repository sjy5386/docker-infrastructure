# Runs once, when the data volume is empty. The image's entrypoint sources this
# file and provides docker_process_sql.
# 172.16.0.0/12 is the range Docker assigns to its networks by default, so the
# account stays unusable from public and Tailscale addresses. MariaDB needs
# a netmask here: it accepts /12 without an error, but the account never matches.
docker_process_sql <<SQL
CREATE USER 'backup'@'172.16.0.0/255.240.0.0' IDENTIFIED BY '${MARIADB_BACKUP_PASSWORD}';
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, PROCESS, RELOAD, BINLOG MONITOR
  ON *.* TO 'backup'@'172.16.0.0/255.240.0.0';
SQL
