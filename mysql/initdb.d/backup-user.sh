# Runs once, when the data volume is empty. The image's entrypoint sources this
# file and provides docker_process_sql.
docker_process_sql <<SQL
CREATE USER 'backup'@'%' IDENTIFIED BY '${MYSQL_BACKUP_PASSWORD}';
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, PROCESS, RELOAD, REPLICATION CLIENT
  ON *.* TO 'backup'@'%';
SQL
