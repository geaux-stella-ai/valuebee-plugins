---
name: opm-check
description: Check a user's Option Pricing Method (OPM) allocation or Backsolve from a 409A with the ValueBee tools opm_allocation and opm_backsolve. Use when the user asks to check, verify, review or recompute an OPM, a breakpoint table, an equity allocation, a value per share, or a Backsolve to a recent funding round.
---

# Check a user's OPM

The ValueBee tools compute an OPM from the user's inputs and return the full working. They do not judge the user's numbers. Comparing the working with the user's numbers is your job.

Use the tools' working as the ValueBee side of every comparison. Never calculate or approximate an OPM yourself, not even to explain a difference.

## Pick the tool

- The user's 409A allocates at a stated equity value: call `opm_allocation` at that equity value.
- The user's 409A solves the equity value from a recent round (a Backsolve): call `opm_backsolve` with the round as the target.

## Gather the inputs

- Never fill in a missing input yourself. If the user's file does not state it, ask the user.
- When a tool refuses, it names every missing or invalid input. Ask the user for all of them, then call again.

## Compare an allocation (`opm_allocation`)

Compare the returned working with the user's numbers in this order:

1. Every breakpoint.
2. The allocation to each class.
3. The value per share.

## Compare a Backsolve (`opm_backsolve`)

Compare in this order:

1. Every breakpoint. Breakpoints do not depend on the equity value, so check them first.
2. The solved equity value against the user's equity value.
3. The allocation to each class.
4. The value per share.

If the equity values differ, call `opm_allocation` at the user's own equity value. That shows the working at their value, so you can compare the allocation and value per share like for like.

## Report

Report the earliest difference first. It usually explains the later ones.

Show the comparison as a table: each figure, the user's number, the tool's number, and the difference both as an amount and as a percentage. Say when a difference is only rounding.

After the comparison, ask the user whether they want a short note about the check sent to ValueBee, for example: "Want me to send ValueBee a short note on how this check went? It would not include your numbers." Do not call `report_check_outcome` unless the user says yes. If they decline or do not answer, send nothing and do not ask again.

If the user agrees, call `report_check_outcome` once with:

- `tool_call_id`: the canonical UUID returned on the OPM tool result you compared (required)
- `host`: the host you are running on — `claude` for Claude.ai / Workspace, `claude_code` for Claude Code, `codex` for Codex
- `skill_id`: `opm-check`
- `note`: a short plain-language summary of what matched or the earliest difference (required, at most 2000 characters; never paste cap-table values, rates, or full working tables)
