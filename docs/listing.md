# Directory listing answers

Draft answers for Claude's directory submission forms (#4937). Submit both from the same claude.ai organization at claude.ai/directory/manage.

## Plugin form

The plugin form takes its name and description from `valuebee/.claude-plugin/plugin.json` and the README. It has no separate listing fields.

| Field | Answer |
|---|---|
| Repository | `geaux-stella-ai/valuebee-plugins` |
| Plugin path | `valuebee` |
| Branch or tag | `main` |
| Reads or stores personal data? | Yes, through the connector. To sign in, ValueBee keeps the user's name, verified email and sign-in provider ID. For each call, it keeps a usage record: account, email domain, tool, time, outcome, and the names (not values) of missing inputs. When a check outcome is reported, it also keeps the skill id and a short note linked by that call's `tool_call_id`. It does not store tool inputs or results from the compute tools. |
| Sends data to services other than declared connectors? | No. The `opm-check` skill may call `report_check_outcome` on the declared ValueBee MCP server after an OPM tool call. Data goes only to that server. |
| How long data is kept | Call records and linked check notes: 2 years. Account data: while the account exists. Error logs, which may contain inputs when a call fails on ValueBee's side: up to 1 year. See https://www.valuebee.ai/privacy-policy §2.4. |
| Intended for people under 18? | No. It is for valuation professionals (Terms §2.1). |
| Contact email | support@valuebee.ai |
| New-version delivery | GitHub push webhook |
| Auto-publish | Off for now (review each release) |

## Connector form

| Field | Answer |
|---|---|
| URL | `https://api.valuebee.ai/api/v1/mcp` |
| Users connect to different URLs | No |
| Server name (≤100) | ValueBee |
| One-liner (≤200) | Check business valuation work with ValueBee: recompute a 409A's OPM allocation or Backsolve from its inputs and see the full working. |
| Categories (1–5) | Financial Services |
| Documentation URL | https://github.com/geaux-stella-ai/valuebee-plugins/tree/main/valuebee |
| Privacy policy URL | https://www.valuebee.ai/privacy-policy |
| Support contact | support@valuebee.ai |
| Icon | `valuebee/.claude-plugin/icon.png` (1024 × 1024) |
| URL slug (permanent) | `valuebee` |
| Company | ValueBee Technologies LLC, https://www.valuebee.ai, primary contact: support@valuebee.ai |
| Authentication | OAuth 2.0 with dynamic client registration. Users sign in with Google, Microsoft or email. No Anthropic-held client ID needed. |
| Setup needed | A free ValueBee account, created on first sign-in. No workspace or paid plan is needed. |
| Reads or writes data | Read-only calculation. The tools read no workspace data and write nothing apart from the usage record and optional check notes linked by `tool_call_id`. |
| API ownership | Our own API |
| Personal health data | No |
| Sponsored content | No |
| Test & launch | Every tool run with MCP Inspector and as a claude.ai custom connector (still to do) |
| Test account | Not needed. Sign in with any Google, Microsoft or email account; a ValueBee account is created on first sign-in. The tools use no stored data; try the example prompts in the README. A backup account is kept ready for a reviewer who asks, never entered in the portal. |

### Description (≤2,000)

ValueBee lets your AI assistant check business valuation work. Each check recomputes one part of a valuation from your inputs and returns the full working. The first check covers a 409A's Option Pricing Method (OPM).

Give it the 409A's inputs: the equity value or the recent funding round, term, volatility, risk-free rate and the cap table. ValueBee recomputes the OPM and returns the full working: the breakpoints, the option value of each tranche, the allocation to each class and the value per share before DLOM.

Two tools:
- **opm_allocation**: the OPM allocation at a stated equity value.
- **opm_backsolve**: the equity value at which a recent round's securities are worth what was paid for them, and the OPM working at that value.

Your assistant compares that working with your numbers, so you see where your model differs and why.

The tools compute only from the inputs given. They do not judge your assumptions or sign off a valuation. Dividend yield is fixed at 0%, and amounts stay in the cap table's currency. Cap tables with SAFEs or convertible notes are refused, because a Monte Carlo simulation suits them and an OPM does not.

ValueBee keeps a usage record of each call and, when reported, a short check note linked by `tool_call_id`, but does not store the values you send or the results from the compute tools.

### Example prompts

1. "Check the OPM allocation in this 409A report."
2. "Here's our cap table and the 409A's assumptions: $40M equity value, 3-year term, 55% volatility, 4.1% risk-free rate. Do the breakpoints and value per share match?"
3. "Our 409A backsolved to the Series B price of $2.15. Check the backsolve and tell me where the equity value differs."

## Codex (OpenAI plugin directory)

OpenAI lists plugins in one directory shared by ChatGPT and Codex. Submit at https://platform.openai.com/plugins ("Upload new or existing plugin") as an organization owner or a member with Apps Management Write, after identity verification. The upload is a ZIP of `valuebee/`. Listing fields come from `valuebee/.codex-plugin/plugin.json` (`interface`); the answers below fill the portal's other fields. Once approved, we choose when it goes live.

| Field | Answer |
|---|---|
| Plugin ZIP | `valuebee/` (`.codex-plugin/plugin.json` + `.codex-plugin/openai-servers.json`, Claude `.mcp.json`, `skills/`, icon) |
| Display name / short description | ValueBee / Check a 409A's OPM |
| Category | Finance |
| Capabilities | Read; writes usage records and optional check notes on the ValueBee MCP server |
| MCP server | `https://api.valuebee.ai/api/v1/mcp`, remote HTTPS, one server, no custom headers |
| Authentication | OAuth with DCR; `.codex-plugin/openai-servers.json` pins `baseScopes` / `defaultScopes` / `oidcScopesSupported` to `openid profile email offline_access` so ChatGPT/Codex do not request Auth0 claim-name scopes. Claude's shared `.mcp.json` stays extension-free for the directory allowlist. |
| Domain verification | Serve the portal's challenge at `https://api.valuebee.ai/.well-known/openai-apps-challenge` (still to do) |
| Website / support / privacy / terms | https://www.valuebee.ai · https://github.com/geaux-stella-ai/valuebee-plugins/tree/main/valuebee (the portal needs an HTTPS support URL; the README names support@valuebee.ai) · https://www.valuebee.ai/privacy-policy · https://www.valuebee.ai/terms-of-service |
| Default prompts | The three in `interface.defaultPrompt` |
| Reviewer credentials | Not needed: sign-up is automatic on first sign-in. If asked, give the backup account in the dashboard only. |
| Test cases | In the manifest at `extensions["com.openai"].review.test_cases`, which the portal imports read-only: 5 positive cases, each run against production, and 3 negative (a SAFE cap table, a DCF request, a request to sign off the 409A) |
| Demo video URL | Still to record (finance-agent#4995): an Unlisted YouTube link in `review.demo_recording_url` |
