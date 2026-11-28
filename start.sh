#!/bin/sh
# Start Postgres on the volume (localhost only), run Umami, and stop Postgres cleanly when Fly stops the VM.
set -e
mkdir -p /data/pgdata /run/postgresql
chown postgres:postgres /data/pgdata /run/postgresql
[ -f /data/pgdata/PG_VERSION ] || su-exec postgres initdb -D /data/pgdata --auth=trust -E UTF8 --locale=C
rm -f /data/pgdata/postmaster.pid   # stale lock if the VM was ever killed hard
su-exec postgres pg_ctl -D /data/pgdata -w start -o "-c listen_addresses=localhost -c shared_buffers=32MB"
su-exec nextjs sh scripts/start-docker.sh &
set +e
trap 'kill $!' INT TERM
wait $!; wait $! 2>/dev/null   # second wait lets Umami finish exiting after a stop signal
su-exec postgres pg_ctl -D /data/pgdata -m fast stop
