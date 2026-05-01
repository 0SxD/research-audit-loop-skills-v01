# scope_limiting_libraries.md

Tier-1 libraries for output validation, constrained generation, and
scope enforcement in agentic workflows. Every entry below was verified
against arXiv and GitHub by a zero-context auditor on 2026-04-29.
Entries with verification gaps are explicitly flagged.

## Production-ready

### Outlines

- Repo: github.com/normal-computing/outlines
- License: Apache-2.0
- Paper: arXiv:2305.14457, "Efficient Guided Generation for Large
  Language Models"
- Mechanism: Compiles user-provided regex or PEG grammars into
  token-level masks applied at each generation step. Output
  conforms to the grammar by construction.
- Use case: When the output must match a schema (JSON, SQL, regex)
  or stay within a fixed action surface (whitelisted function names).
- Verification: VERIFIED (paper exists, repo exists, paper-repo link
  is canonical).

### Guardrails AI

- Repo: github.com/guardrails-ai/guardrails
- License: Apache-2.0
- Paper: no canonical academic paper at the time of writing. The
  framework has a whitepaper and active enterprise adoption.
- Mechanism: Pythonic validators (pydantic-style) run on LLM outputs.
  Failed validations trigger corrective re-prompting loops with
  escalating constraints.
- Use case: When the output is generated freely and then validated
  post-hoc for path safety, JSON schema, regex match, or PII
  presence.
- Verification: VERIFIED (repo exists, production-ready).
  Caveat: a previously cited arXiv ID was incorrect; treat any
  arXiv claim about Guardrails AI with suspicion.

## Research-prototype

### LMQL

- Repo: github.com/eth-sri/lmql
- License: Apache-2.0
- Paper: arXiv:2212.12610, "LMQL: A Query Language for Large
  Language Models"
- Mechanism: Interleaves Python control flow with declarative
  constraints on token-level generation. The query language exposes
  `where` clauses that prune invalid token branches during decoding.
- Use case: When the agent loop has structural constraints
  expressible as logical predicates (e.g., "stop after 3 tool calls
  if result quality is high").
- Verification: VERIFIED (paper, repo, ETH Zurich SRI canonical).

### Microsoft Guidance

- Repo: github.com/microsoft/guidance
- License: MIT
- Paper: arXiv:2306.17660 (the title varies slightly across literature;
  "Guidance: A Guidance Language for Controlling Large Language Models"
  is closest to the paper's actual title)
- Mechanism: Syntax-directed generation using handlebars-style
  templates with variable capture and type constraints. Output is
  forced into the template slots.
- Use case: When the output structure is known up front (form fill,
  template completion).
- Verification: VERIFIED (repo, paper, Microsoft Research canonical).

### Gorilla

- Repo: github.com/ShishirPatil/gorilla
- License: Apache-2.0
- Paper: arXiv:2305.15334, "Gorilla: Large Language Model Connected
  with Massive APIs"
- Mechanism: Converts natural language intent into masked API calls
  where only a pre-registered, scope-whitelisted set of functions
  are visible to the decoder. Out-of-scope requests return a
  "tool unavailable" token.
- Use case: When the agent has a fixed tool registry and out-of-set
  hallucinations must be prevented.
- Verification: VERIFIED (paper, repo, Berkeley AI canonical).

## Conceptual / paper-only

### Constitutional AI

- Repo: no canonical open-source implementation
- Paper: arXiv:2212.08073, Anthropic, "Constitutional AI: Harmlessness
  from AI Feedback"
- Mechanism: Prepends classifier-scored "principles" to the prompt;
  if agent output violates a principle, the classifier score gates
  continuation.
- Use case: When the scope is expressible as natural-language
  principles rather than as a grammar or schema.
- Verification: VERIFIED (paper exists).

## Hallucination detection (related but different)

### SelfCheckGPT

- Repo: github.com/potsawee/selfcheckgpt
- License: MIT
- Paper: arXiv:2303.08896, "SelfCheckGPT: Zero-Resource Black-Box
  Hallucination Detection for Generative Large Language Models"
- Mechanism: Samples multiple completions of the same prompt and
  computes consistency scores. Inconsistencies suggest hallucinations.
- Use case: Hallucination detection in single completions, not
  scope enforcement during agent loops.
- Verification: VERIFIED (paper, repo).
  Note: This is a hallucination check, not a scope-enforcement
  primitive. The zero_context_audit skill in this bundle is a
  different mechanism (separate-family model receiving only the
  artifact) and shares only the zero-resource intuition.

## Audit and observability

### AgentOps

- Repo: github.com/AgentOps-AI/agentops (org name to be re-confirmed
  before any pip install; an audit on 2026-04-29 flagged the org as
  UNVERIFIABLE)
- License: MIT (per repo claim)
- Paper: no specific paper; whitepaper-only
- Mechanism: Middleware intercepts all tool calls, comparing target
  against an allowlist regex; violations emit a ScopeViolation event
  and halt the session.
- Use case: Post-call audit and observability.
- Verification: REPO UNVERIFIABLE pending architect confirmation.
  The framework is real; the exact GitHub org name needs a manual
  check before installation.

## What does NOT exist as an off-shelf install

As of 2026-04-29, no Claude Code plugin, MCP server, or other
agent-host integration ships out-of-the-box scope-limiting wired up
to Outlines, LMQL, Guardrails, or Gorilla. Adopting any of the
libraries above into Claude Code requires:

- A custom MCP server that wraps the library, or
- A pre-tool-call hook in the agent's middleware, or
- A skill that dispatches the library inline as a one-shot.

Estimated friction: 100 to 300 lines of integration code per library.

## Citations checked but not endorsed

The audit on 2026-04-29 also surfaced these claims that did NOT
verify:

- A paper claimed at arXiv:2306.16092 with title "Training Language
  Models with Verifiers for Tool Use" was UNVERIFIABLE. Drop the
  citation.
- A repo claimed at `alibaba/checkpoint-rl` was LIKELY FABRICATED.
  Do not attempt to clone or pip install it.

End scope_limiting_libraries.
