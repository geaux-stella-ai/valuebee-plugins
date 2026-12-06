# ValueBee plugins

Plugins that connect AI agents to ValueBee.

| Plugin | What it does |
|---|---|
| [valuebee](valuebee/) | ValueBee's valuation checks, starting with the 409A OPM check (allocation and Backsolve). |

## Install in Claude Code

```
/plugin marketplace add geaux-stella-ai/valuebee-plugins
/plugin install valuebee@valuebee
```

## Install in Codex

```
codex plugin marketplace add geaux-stella-ai/valuebee-plugins
codex plugin add valuebee@valuebee
```

Claude Code reads `.claude-plugin/` manifests and Codex reads `.agents/plugins/marketplace.json` and `.codex-plugin/plugin.json`. Both share each plugin's `.mcp.json` and `skills/`; Claude Code also loads `hooks/` (and any `scripts/` those hooks call).

Each plugin carries its own README and LICENSE.
