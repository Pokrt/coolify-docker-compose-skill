# mempool on Coolify

Self-hosted [mempool.space](https://github.com/mempool/mempool) explorer, one Coolify compose stack.

## What you need

- A server with **~1 TB of disk** (mainnet chain ~700 GB, plus txindex, growing). Pruned nodes do not work, mempool needs `txindex=1`.
- Patience: initial block download takes days. mempool shows data as soon as bitcoind answers RPC, but block history fills in as sync proceeds.
- Optional: an Electrum server (romanz/electrs or Fulcrum) for address lookups. Without it everything else works.

## Deploy

1. Coolify → New Resource → **Docker Compose Empty**, paste `docker-compose.yml`. Or push this folder to a repo and use the Docker Compose build pack.
2. Coolify fills `SERVICE_PASSWORD_RPC`, `SERVICE_PASSWORD_DB`, `SERVICE_PASSWORD_DBROOT` and assigns the domain from `SERVICE_FQDN_WEB_8080`. If you would rather hold the passwords yourself, run `./gen-compose.sh`: it writes `docker-compose.ready.yml` with the placeholders filled and the values to `secrets.env`, both gitignored and mode 600. Set the domain to what you want, port suffix `:8080` stays.
3. Deploy. `bitcoind` starts unhealthy for up to 10 minutes on first boot; the stack stays green after that.

## Already have a node

Delete the `bitcoind` service and its volume, then set in Coolify's env panel:

```
CORE_RPC_HOST=<ip or hostname>
CORE_RPC_PORT=8332
CORE_RPC_USERNAME=<user>
```

and overwrite `SERVICE_PASSWORD_RPC` with the node's rpcpassword. If the node is another Coolify resource, enable "Connect to predefined network" and use its `<name>-<uuid>` hostname.

## Address lookups

Run electrs or Fulcrum against the same bitcoind, then set `MEMPOOL_BACKEND=electrum`, `ELECTRUM_HOST`, `ELECTRUM_PORT`.

## Knobs

| Var | Default | Note |
|---|---|---|
| `BITCOIND_DBCACHE_MB` | 2000 | Raise to 4000 to 8000 during initial sync if RAM allows. |
| `MEMPOOL_INDEXING_BLOCKS_AMOUNT` | false | `-1` indexes full block history into MariaDB (slow, tens of GB). |
| `MEMPOOL_NETWORK` | mainnet | `testnet` / `signet` need matching bitcoind flags. |
