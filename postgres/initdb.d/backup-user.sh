# Runs once, when the data volume is empty. The image's entrypoint sources this
# file and provides docker_process_sql.
# pg_read_all_data alone is not enough for a full dump: tables with row-level
# security need BYPASSRLS, and large objects need lo_compat_privileges before 19.
docker_process_sql --set=password="$POSTGRES_BACKUP_PASSWORD" <<'SQL'
CREATE ROLE backup LOGIN BYPASSRLS PASSWORD :'password';
GRANT pg_read_all_data TO backup;
ALTER ROLE backup SET lo_compat_privileges = on;
SQL
