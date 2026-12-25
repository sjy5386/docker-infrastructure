# Runs once, when the data volume is empty. The image's entrypoint sources this file.

# Unlike MySQL, PostgreSQL limits where an account can connect from here, not in the
# account itself. The first matching line wins. postgres can only use the local socket.
# 172.16.0.0/12 is the range Docker assigns to its networks by default, so the
# backup account stays unusable from public and Tailscale addresses.
cat > "$PGDATA/pg_hba.conf" <<'HBA'
local  all  all                             trust
host   all  backup           172.16.0.0/12  scram-sha-256
host   all  postgres,backup  all            reject
host   all  all              all            scram-sha-256
HBA

echo "include_dir = '/etc/postgresql/conf.d'" >> "$PGDATA/postgresql.conf"
