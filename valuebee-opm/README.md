# ValueBee OPM Check

Check a 409A's Option Pricing Method (OPM) work with ValueBee. Give your agent the 409A's inputs — the equity value or the recent round, term, volatility, risk-free rate and the cap table — and ValueBee recomputes the OPM and returns the full working: breakpoints, option value of each tranche, allocation to each class and value per share before DLOM. The agent then compares that working with your numbers step by step and reports the earliest difference first.

ValueBee does not judge or sign off your valuation. It shows its own computation so you can see where yours differs.

## What's in the plugin

- **MCP server** `https://api.valuebee.ai/api/v1/mcp` with two tools:
  - `opm_allocation` — the OPM allocation at a stated equity value.
  - `opm_backsolve` — the equity value at which a recent round's securities are worth what was paid for them, and the OPM working there.
- **Skill** `opm-check` — how the agent compares the working with your numbers: breakpoints first, then (for a Backsolve) the solved equity value, then the allocation per class, then value per share.

## Getting started

1. Install the plugin. In Claude Code:

   ```
   /plugin install valuebee-opm --marketplace geaux-stella-ai/valuebee-plugins
   ```
2. When the agent first calls a ValueBee tool, sign in with Google, Microsoft or your email. If you don't have a ValueBee account yet, signing in creates one.
3. Share your 409A or its inputs and ask for a check.

## Example prompts

- "Check the OPM allocation in this 409A report."
- "Here's our cap table and the 409A's assumptions: $40M equity value, 3-year term, 55% volatility, 4.1% risk-free rate. Do the breakpoints and value per share match?"
- "Our 409A backsolved to the Series B price of $2.15. Check the backsolve and tell me where the equity value differs."

## What data is sent

The inputs you or your agent pass to a tool — the equity value or round price, term, volatility, risk-free rate and the cap table's classes and terms — are sent to ValueBee's server over HTTPS to compute the OPM. The tools read no other data from your ValueBee workspace. The plugin runs no local code. See the privacy policy: https://www.valuebee.ai/privacy-policy.

## Limits

- The dividend yield is fixed at 0%.
- Amounts stay in the cap table's own currency; nothing is converted.
- Cap tables with SAFEs or convertible notes are refused: an OPM is not suitable for them, and a Monte Carlo simulation is.

## Troubleshooting

- **Sign-in succeeds but the tools are refused.** Your email must be verified, it must not already belong to an account you sign in to another way (use that sign-in method instead), and your account must be active. Contact support if none of these explains it.
- **A tool refuses the request.** The refusal names every missing or invalid input. Provide those values and ask again. Rates are fractions: 0.55 for 55%.
- **The Backsolve is refused as unreachable.** No equity value reproduces the target price with these inputs. Check the target class, its price and the cap table terms.

## Support

- Support: support@valuebee.ai
- Security reports: security@valuebee.ai

Copyright © 2026 ValueBee Technologies LLC. See [LICENSE](LICENSE).
