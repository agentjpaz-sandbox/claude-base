# claude-base

The public base for a Claude Code setup and its cloud environments: generic plugins, settings
and environment setup that anyone could use. Nothing private lives here.

| Path | What |
|---|---|
| `environments/setup.sh` | install tools into a cloud environment: `bash -s -- tofu shellcheck` |
| `plugins/<name>/` | generic plugins, listed in `.claude-plugin/marketplace.json` |
| `bin/check-public` | the check that keeps private details out (CI runs it with gitleaks) |

```sh
claude plugin marketplace add agentjpaz-sandbox/claude-base
claude plugin install <name>@claude-base
```

Private setups build on this one from their own repos.
