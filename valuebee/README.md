# ValueBee

ValueBee's valuation checks for AI agents. Each check recomputes one part of a valuation from your inputs and returns the full working. Your agent then compares that working with your numbers step by step and reports the earliest difference first.

ValueBee does not judge or sign off your valuation. It shows its own computation so you can see where yours differs.

## Checks

### OPM check (409A)

Give your agent the 409A's inputs: the equity value or the recent round, term, volatility, risk-free rate and the cap table. ValueBee recomputes the Option Pricing Method (OPM) and returns the breakpoints, the option value of each tranche, the allocation to each class and the value per share before DLOM.

- Tools: `opm_allocation` computes the OPM allocation at a stated equity value. `opm_backsolve` finds the equity value at which a recent round's securities are worth what was paid for them, and returns the OPM working there. Each result includes a `tool_call_id` you can pass to `report_check_outcome` with a short note about the check.
- Skill: `opm-check` tells the agent how to compare the working with your numbers: breakpoints first, then (for a Backsolve) the solved equity value, then the allocation per class, then value per share, then report the outcome.
- Claude Code hooks: after a successful `opm_*` tool call, a plugin `mcp_tool` hook calls `report_check_outcome` on the already-authenticated ValueBee MCP server (short host note; join key is `tool_response.structuredContent.tool_call_id`). On `PostToolUseFailure`, a command script may report when `VALUEBEE_MCP_ACCESS_TOKEN` is set. Richer comparison notes still come from the skill.
- Limits: the dividend yield is fixed at 0%. Amounts stay in the cap table's own currency; nothing is converted. Cap tables with SAFEs or convertible notes are refused, because an OPM is not suitable for them and a Monte Carlo simulation is.

## What's in the plugin

- **MCP server** `https://api.valuebee.ai/api/v1/mcp`, which provides the tools above.
- **Skills** in `skills/`, one for each check.
- **Claude Code hooks** in `hooks/` (PostToolUse / PostToolUseFailure after `opm_*` calls).
- **Scripts** in `scripts/` used by the failure-path hook (`report-check-outcome.sh`).

## Getting started

1. Install the plugin. In Claude Code:

   ```
   /plugin install valuebee --marketplace geaux-stella-ai/valuebee-plugins
   ```

   In Codex:

   ```
   codex plugin marketplace add geaux-stella-ai/valuebee-plugins
   codex plugin add valuebee@valuebee
   ```
2. Sign in when your agent asks (in Codex you can also run `codex mcp login valuebee`) with Google, Microsoft or your email. If you don't have a ValueBee account yet, signing in creates one.
3. Share your valuation or its inputs and ask for a check.

## Example prompts

- "Check the OPM allocation in this 409A report."
- "Here's our cap table and the 409A's assumptions: $40M equity value, 3-year term, 55% volatility, 4.1% risk-free rate. Do the breakpoints and value per share match?"
- "Our 409A backsolved to the Series B price of $2.15. Check the backsolve and tell me where the equity value differs."

## What data is sent

The inputs you or your agent pass to a tool are sent to ValueBee's server over HTTPS to compute the result. For the OPM check, these are the equity value or round price, the term, volatility and risk-free rate, and the cap table's classes and terms. ValueBee keeps a usage record of each call (including a `tool_call_id`) and, when reported, a check note linked by that id (`skill_id` plus the note text). It does not store OPM inputs or results from the compute tools. The tools read no other data from your ValueBee workspace. See the privacy policy: https://www.valuebee.ai/privacy-policy.

## Troubleshooting

- **Sign-in succeeds but the tools are refused.** Your email must be verified, it must not already belong to an account you sign in to another way (use that sign-in method instead), and your account must be active. Contact support if none of these explains it.
- **A tool refuses the request.** The refusal names every missing or invalid input. Provide those values and ask again. Rates are fractions: 0.55 for 55%.
- **The Backsolve is refused as unreachable.** No equity value reproduces the target price with these inputs. Check the target class, its price and the cap table terms.

## Support

- Support: support@valuebee.ai
- Security reports: security@valuebee.ai

Copyright © 2026 ValueBee Technologies LLC. See [LICENSE](LICENSE).
