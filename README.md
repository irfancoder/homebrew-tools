# homebrew-tools

Homebrew formulae for [irfancoder](https://github.com/irfancoder)'s tools.

| Formula | What it is |
|---|---|
| `team` | Four Claude Code agents in the Herdr app: you lead, they build. From [agent-tools](https://github.com/irfancoder/agent-tools). |

```bash
brew install irfancoder/tools/team
```

Updates: `brew upgrade team`.

## Releasing a new version

Tag the tool's repo, then in its formula update `url` to the new tag's tarball and `sha256` to its checksum:

```bash
curl -sL https://github.com/irfancoder/agent-tools/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```

Check the formula before pushing:

```bash
brew install --build-from-source irfancoder/tools/team && brew test team && brew audit --strict team
```
