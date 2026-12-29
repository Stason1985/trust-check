# Trust Check — pre-send verification

Compares prices, areas, dates, phone numbers and links in a finished text against
local source files, flags mismatches, and runs a publish-readiness checklist.
Fully offline, no network or external APIs.

## Install

```bash
npx -y skills add Stason1985/trust-check
```

or copy `skills/trust-check` into `~/.claude/skills/trust-check/` and run
`python3 skills/trust-check/scripts/trust_check.py --demo`.

## Usage

```bash
python3 skills/trust-check/scripts/trust_check.py --text draft.md --sources src/ --out report/
python3 skills/trust-check/scripts/trust_check.py --checklist --photos 21 --text draft.md
```

Exit code is `2` when a mismatch is found.

- MCP: `https://spru-skills-mcp.spru.run/mcp/trust-check/mcp`
- npm: `npx -y @szhmi/trust-check-spru`

## Requirements

Python 3.12, standard library only. No network needed.

## License

MIT © Stas Shakun / S.T.
