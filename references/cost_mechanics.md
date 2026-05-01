# cost_mechanics.md

When to dispatch a sub-agent vs do the work inline. This applies to any
orchestrator-style workflow where a premium model could either do the
work itself or delegate to a cheaper model.

## The math

LLM API providers bill per inference call (input plus output tokens),
not per wall-clock time. While a sub-agent runs, the parent
orchestrator does no inference and pays nothing for the wait. The
parent context stays loaded but no tokens are charged until the
parent's next turn.

Net savings come from this asymmetry:

- Doing N tokens of work in the parent costs `parent_rate * N`.
- Delegating N tokens of work to a sub-agent costs `child_rate * N`
  for the child, plus `parent_rate * R` for the return blob R.
- If R is much smaller than N (concise summary, not full transcript),
  total cost drops significantly.

Empirical example, 2026-04-29:

- Parent: claude_opus_4_7
- Sub-agent: kimi-k2-thinking via OpenRouter
- Sub-agent generated 9600 output tokens at $2.50 per M = $0.024
- Return blob into parent: 9600 tokens of Markdown, parsed and
  summarized by parent in roughly 2000 tokens of follow-up turn.
  At Opus rates, that follow-up costs much less than running the
  9600 tokens of synthesis in Opus directly.

## When orchestration is cheaper

- Task generates substantial tokens (rule of thumb: more than 5000
  output tokens, or many tool loops).
- Return blob to parent is small (concise summary, structured data,
  not full transcript).
- Parent has other work it could be doing in parallel (so the wait
  is not a productivity loss).

## When orchestration is more expensive

- Task is small enough that dispatch overhead exceeds savings. The
  dispatch overhead is the system prompt boilerplate, the context
  setup, and the round-trip latency. For tasks under 1000 output
  tokens, dispatch is usually a net loss.
- Sub-agent returns a bloated transcript that inflates every
  subsequent parent turn. Tell the sub-agent to be concise.
- Sequential chains where the parent must read and decide between
  each step. Round-trip context costs accumulate.

## Practical rules

1. Always tell the sub-agent to report concisely. Set length caps in
   the prompt. Bloated returns recur as cost on every follow-up turn
   in the parent context.
2. Prefer background dispatch for genuinely independent parallel work.
   The parent can do other work or end the turn while the sub-agent
   runs.
3. For read / advise / orchestrate / review work (small targeted
   reads, reasoning over short context, designing plans, reviewing
   diffs), do it inline in the parent. Dispatch overhead is not
   worth it.
4. For execution-heavy tasks (long synthesis, mass file work, repeated
   tool loops, big code generation), dispatch.

## Cost ceiling enforcement

The research_loop skill enforces a per-workstream cost ceiling. The
ceiling is set as USD up front and tracked per chunk dispatch.

- At 50 percent of ceiling, the loop emits a warning.
- At 90 percent of ceiling, the loop pauses and surfaces a
  partial-results decision packet to the architect.
- At 100 percent, the loop halts.

The auditor pass is included in the ceiling estimate.

## Citations

- The empirical run on 2026-04-29 paraphrased in
  `references/audit_pattern_origin.md`.
- OpenRouter pricing page at openrouter.ai (live, slugs change).

End cost_mechanics.
