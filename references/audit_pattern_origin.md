# audit_pattern_origin.md

The zero_context_audit skill was empirically validated on a real
research-synthesis run on 2026-04-29. This file paraphrases the run
with all session-internal identifiers, API keys, and personal-path
references redacted.

## The run

- A research synthesis was produced by `moonshotai/kimi-k2-thinking`
  (via OpenRouter, OpenAI-skin dispatch). Input: roughly 2000 tokens
  of prompt; output: roughly 9600 tokens of structured Markdown
  covering a tool catalog and a check plan.
- The synthesis self-flagged uncertainty markers throughout
  ("from training, not verified") for several claims.
- The synthesis was audited by `deepseek/deepseek-v4-pro` (via
  OpenRouter, OpenAI-skin dispatch). Input: roughly 5000 tokens
  including the artifact and the audit prompt; output: roughly
  3400 tokens of structured CHECK sections.

## What the audit caught

The auditor produced verdicts in three CHECK categories:

- **CHECK 1: arXiv IDs.** Of 8 cited paper IDs, 5 were VERIFIED, 1 had
  WRONG TITLE (real ID, slightly different title), 1 had WRONG ID
  (the cited ID was a different paper entirely), and 1 was
  UNVERIFIABLE (the auditor had no recollection of a paper at that ID
  with that title; high fabrication risk).
- **CHECK 2: GitHub repos.** Of 8 cited repos, 6 were VERIFIED, 1 was
  LIKELY FABRICATED (no such repo in the auditor's knowledge), and 1
  was UNVERIFIABLE (the org name was uncertain).
- **CHECK 3: CLI commands.** All command-syntax claims were
  UNVERIFIABLE because the auditor had no specific knowledge of the
  CLI's subcommand surface. The auditor explicitly flagged this gap
  rather than guessing.

## What the audit missed

The audit's CHECK 3 result is itself a finding: the auditor lacks
training knowledge of the specific CLI being scrutinized. A future
iteration of the skill should either pair the auditor with a
documentation-fetch step (Tier 1 source) or escalate CLI claims to
the architect.

## Why a different family

The audit was structurally sound because the auditor and synthesizer
were from different model families (Moonshot Kimi vs DeepSeek). The
two models have different training corpora, different preferred
phrasings, and different fabrication-prone topics. A same-family
audit (e.g., Kimi auditing Kimi) would have shared blind spots and
missed fabrications that look plausible to that family.

## Why zero context

The auditor received only the artifact and the audit prompt. It did
not see the parent's reasoning, the parent's intent, the parent's
prior turns, or any context about why the synthesis was produced.
This prevented the auditor from inheriting the parent's framing or
defending the parent's choices. The auditor had no incentive to be
polite.

## The pattern, generalized

```
1. Synthesizer (model A, family X) produces artifact.
2. Architect or orchestrator decides to audit.
3. Auditor (model B, family Y, where Y != X) is dispatched with:
     - The artifact (full text)
     - The audit prompt template
     - No project context, no parent reasoning, no prior turns
4. Auditor produces structured CHECK sections plus OVERALL FINDINGS.
5. Workflow halts on any LIKELY FABRICATED finding.
6. Architect issues final verdict.
```

The pattern works because the structural constraints (different
family, zero context) are independent of the content domain. The same
shape audits research reports, code generations, plans, and documents.

## Cost of the empirical run

- Synthesizer: $0.025 (kimi-k2-thinking, 235 seconds).
- Auditor: $0.019 (deepseek-v4-pro, 147 seconds).
- Total: $0.044 for one research synthesis plus one audit.

A full workstream that runs the synthesis-audit loop multiple times
across a corpus is bounded by the cost ceiling enforced in the
research_loop skill.

End audit_pattern_origin.
