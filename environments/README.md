# Cloud environments

`setup.sh` installs tools into a Claude Code cloud environment. Because this repo is public,
an environment's setup script can fetch it without a token:

```sh
curl -fsSL https://raw.githubusercontent.com/agentjpaz-sandbox/claude-base/main/environments/setup.sh \
  | bash -s -- tofu shellcheck
```

| Tool | Version |
|---|---|
| `tofu` | OpenTofu 1.11.2 (linux amd64/arm64) |
| `shellcheck` | distro package, or `shellcheck-py` from PyPI |

Keys and tokens never go in a setup script or here: they belong in the environment's network
secrets or, better, in a CI system that deploys for you.
