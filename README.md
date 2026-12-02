# homebrew-tools

Homebrew formulae for [irfancoder](https://github.com/irfancoder)'s tools.

| Formula | What it is |
|---|---|
| `team` | Four Claude Code agents in the Herdr app: you lead, they build. From [agent-tools](https://github.com/irfancoder/agent-tools). |
| `crew` | A self-driving Claude Code agent team for [agent-kit](https://github.com/irfancoder/agent-kit) projects. From agent-tools. |
| `reka` | Claude Code agents that settle a UI design before anyone codes it: a UX plan, rival designs, your pick. From agent-tools. |
| `herdr-wt` | Git worktrees in Herdr's layout. team, crew and reka install it for you. From agent-tools. |
| `redact` | Truly redact text across many PDFs. From [redact-pdf](https://github.com/irfancoder/redact-pdf). |

```bash
brew install irfancoder/tools/team
```

```bash
brew install irfancoder/tools/crew
```

```bash
brew install irfancoder/tools/reka
```

```bash
brew install irfancoder/tools/redact
```

Updates: `brew upgrade`.

## Releasing a new version

Tag the tool's repo, then point its formulae (agent-tools: `team`, `crew`, `reka`, `herdr-wt`) at the new tag. `bin/update-agent-tools` finds agent-tools' latest tag and rewrites each formula's `url` and `sha256`:

```bash
bin/update-agent-tools --check   # current vs latest tag, changes nothing
bin/update-agent-tools           # update to the latest tag (or pass one: v0.3.3)
```

By hand, the checksum is:

```bash
curl -sL https://github.com/irfancoder/agent-tools/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```

Check the formula before pushing:

```bash
brew reinstall --build-from-source irfancoder/tools/team irfancoder/tools/crew irfancoder/tools/reka && brew test team crew reka herdr-wt && brew audit --strict irfancoder/tools/team irfancoder/tools/crew irfancoder/tools/reka irfancoder/tools/herdr-wt
```

### redact

`redact` comes from [redact-pdf](https://github.com/irfancoder/redact-pdf), which `bin/update-agent-tools` doesn't touch. To release: tag redact-pdf, then update `url` and `sha256` in `Formula/redact.rb`. Bump the pymupdf wheel resources only when redact-pdf's pymupdf pin changes.

```bash
curl -sL https://github.com/irfancoder/redact-pdf/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```

Check it before pushing:

```bash
brew reinstall --build-from-source irfancoder/tools/redact && brew test redact && brew audit --strict irfancoder/tools/redact
```
