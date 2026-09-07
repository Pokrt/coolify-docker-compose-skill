# coolify-docker-compose

[![skills.sh](https://skills.sh/b/Pokrt/coolify-docker-compose-skill)](https://skills.sh/Pokrt/coolify-docker-compose-skill)

An agent skill for writing `docker-compose.yml` files that deploy cleanly on [Coolify](https://coolify.io).

Twelve rules, a template, a pre-push checklist and a symptom-to-fix table. Distilled from a year of deploying real applications to Coolify and from the outages that followed: the intermittent 504 caused by a custom network, ports that were already allocated, frontends that called `localhost`, healthchecks that Traefik refused to route to.

Scope is deploying **your own app** from a git repo with `build:` directives. For turning a third-party service into a Coolify template, see [joshuadavidthomas/agent-skills coolify-compose](https://github.com/joshuadavidthomas/agent-skills/tree/main/coolify-compose). The two complement each other.

Every rule is tagged `[source]` (backed by Coolify's code or docs, with the file named) or `[observed]` (from production deploys, may drift between releases). Validated against Coolify v4.x, September 2026.

## Install

Claude Code:

```sh
npx skills add Pokrt/coolify-docker-compose-skill
```

or clone it straight into your skills directory:

```sh
git clone https://github.com/Pokrt/coolify-docker-compose-skill ~/.claude/skills/coolify-docker-compose
```

Then `/coolify-docker-compose` in any project, or just mention Coolify and it triggers.

Cursor / other agents: copy `SKILL.md` into your rules directory. It is plain markdown with a frontmatter header.

## Example

[`examples/mempool`](examples/mempool) applies the rules to a self-hosted [mempool.space](https://github.com/mempool/mempool) explorer: four services, a bundled Bitcoin Core node, magic-variable passwords, one public domain. Includes a script that emits a paste-ready compose with the passwords filled in.

## Contributing

If a rule is wrong for your Coolify version, open an issue with the version and the deploy log line. Corrections that point at a Coolify source file get merged fast.

## License

MIT
