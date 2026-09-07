#!/bin/sh
# Writes docker-compose.ready.yml with the three SERVICE_PASSWORD_* placeholders replaced
# by random hex (symbol-free, safe on bitcoind's command line). Paste that file into Coolify.
set -eu
cd "$(dirname "$0")"
RPC=$(openssl rand -hex 24); DB=$(openssl rand -hex 24); ROOT=$(openssl rand -hex 24)
sed -e "s/\${SERVICE_PASSWORD_RPC}/$RPC/g" \
    -e "s/\${SERVICE_PASSWORD_DB}/$DB/g" \
    -e "s/\${SERVICE_PASSWORD_DBROOT}/$ROOT/g" docker-compose.yml > docker-compose.ready.yml
chmod 600 docker-compose.ready.yml
echo "wrote docker-compose.ready.yml"
echo "CORE_RPC_PASSWORD=$RPC   (needed if you ever point bitcoin-cli or electrs at this node)"
echo "MYSQL_PASSWORD=$DB"
echo "MYSQL_ROOT_PASSWORD=$ROOT"
