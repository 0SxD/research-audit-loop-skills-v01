# AGENTS.md

This repo is `research-audit-loop-skills`. It packages two composable skills that
work together: a zero-context audit checker for any synthesis output, and a
local research loop that walks a corpus to find specific items the architect
names. Both are designed to run overnight on cheap routed models and surface
to a human-gated verdict.

This file is the universal entry point for any AI coding or research agent
that opens this repository. Read this first. Then read the SKILL.md files
under `skills/` in any order.

## What this is

Two-skill bundle for compound research workflows:

1. `zero_context_audit` checks any synthesis output (research report, plan,
   code generation) for fabrications using a different-family model spawned
   with no parent context. The auditor receives only the artifact and an
   audit rubric. It cannot fall in love with the parent's reasoning because
   it never sees it.

2. `research_loop` walks a named corpus (filesystem, document set, code
   repository, knowledge base) overnight to find specific items defined in
   a target manifest. Outputs a deduplicated finding list with provenance
   for every match. Pairs with `zero_context_audit` for verification.

The bundle is host-agnostic and model-agnostic. Both skills dispatch to
cheap routed models (DeepSeek, Kimi, MiniMax via OpenRouter) by default
and reserve premium models (Opus 4.7, Sonnet 4.6) for orchestration and
final verdicts.

Conformant to AGENTS.md (Linux Foundation Agentic AI Foundation) and
Agent Skills (agentskills.io, Anthropic).

## Setup commands

```
git clone https://github.com/0SxD/research-audit-loop-skills.git
cd research-audit-loop-skills
bash scripts/verify_self.sh
```

Expected output: `verify_self.sh: PASSED (privacy gate clean)` with exit 0.

To produce the text bundle for drag-and-drop hosts:

```
bash scripts/pack_text_bundle.sh
```

Output lands at `dist/research-audit-loop-skills-v0.1.0-text-bundle.zip`.

## Test commands

```
bash scripts/verify_self.sh
```

The script enforces:

1. Privacy blocklist clean (no API keys, no personal-path leaks, no
   contract-restricted terms).
2. AGENTS.md present at repo root.
3. Each SKILL.md frontmatter validates against agentskills.io spec
   (name, description, length bounds).
4. LICENSE file present with recognized SPDX header.
5. CHANGELOG.md present with [Unreleased] and [0.1.0] sections.
6. registry.yaml lists every skill present under `skills/`.

Exit 0 means publish-ready. Exit 1 means stop and surface to the architect.

## Code style

- Markdown for documentation, no em dashes or en dashes anywhere in any file.
- Paraphrase first. Direct quotes capped at 14 words, one quote per source
  maximum, in quotation marks with citation.
- No proprietary or internal-codename leakage. The privacy blocklist is the
  enforcement layer at `build/PRIVACY_BLOCKLIST.md`.
- YAML frontmatter on SKILL.md only. Plain markdown elsewhere.
- Shell scripts: bash, set -euo pipefail, portable POSIX where possible.

## Architecture overview

```
research-audit-loop-skills/
  AGENTS.md                 this file, root governance
  CLAUDE.md                 3-line pointer to AGENTS.md
  GEMINI.md                 3-line pointer to AGENTS.md
  README.md                 human-facing readme
  LICENSE                   Apache-2.0
  LICENSE-DOCS              CC-BY-4.0 for documentation
  CHANGELOG.md              Keep a Changelog 1.1.0
  CONTRIBUTING.md           contribution loop
  NOTICES.md                upstream lineage and license attribution
  registry.yaml             skill registry (cookbook schema)
  authors.yaml              author entries
  .gitignore
  .github/workflows/
    verify.yml              run verify_self.sh on push and PR
  packets/
    PROCEED.md              multi-turn handoff prompt for text-bundle hosts
  skills/
    zero_context_audit/SKILL.md   auditor pattern, prompt template, output schema
    research_loop/SKILL.md        overnight corpus walk with manifest-driven targets
  references/
    audit_pattern_origin.md       the empirical run that produced this skill
    scope_limiting_libraries.md   verified Tier-1 libraries for output validation
    dispatch_via_or.md            shell-out dispatch pattern reference
    cost_mechanics.md             when to dispatch vs do inline (orchestrator math)
  scripts/
    verify_self.sh                privacy and conformance gate
    pack_text_bundle.sh           text-bundle generator
  build/
    PRIVACY_BLOCKLIST.md          blocklist source for verify_self.sh
  dist/
    research-audit-loop-skills-v0.1.0-text-bundle.zip   generated artifact
```

## Privacy guard

`scripts/verify_self.sh` reads `build/PRIVACY_BLOCKLIST.md` and refuses to
green-light any commit that contains a blocklisted term. The blocklist
covers internal codenames, API key shapes, personal-path leaks, and
contract-restricted terms. Run before every commit.

If the script reports a blocklist hit, do not push. Surface the hit to the
architect.

## Sub-agent permissions for downstream agents

This bundle authorizes downstream agents (Claude Code, Codex CLI, Cursor,
Aider, etc.) to:

- Spawn parallel sub-agents to draft individual skill bodies, reference
  documents, and reviewer reports.
- Dispatch one-shot completions to OpenRouter models (DeepSeek, Kimi,
  MiniMax) via the shell-out pattern documented in
  `references/dispatch_via_or.md`.
- Use the zero_context_audit skill to verify any synthesis output before
  declaring a task done.

Constraints:

- Sub-agent output rolls back to a single coordinating agent for synthesis.
- No agent self-issues a release verdict. The architect is the only
  authority that can clear the verdict gate.
- Audit findings of `LIKELY FABRICATED` halt the workflow. No silent fixes.

Default model assignments:

- Synthesis (research, summarization, plan generation): cheap routed model
  via OpenRouter. Default `moonshotai/kimi-k2-thinking` for synthesis,
  `deepseek/deepseek-v4-pro` for code generation.
- Audit (zero-context verification of synthesis): different-family routed
  model. Default `deepseek/deepseek-v4-pro` when synthesizer is Kimi.
  Default `moonshotai/kimi-k2-thinking` when synthesizer is DeepSeek.
- Orchestration (planning, decision packets, architect-facing summaries):
  premium model. Default `claude_opus_4_7`.
- Routine review and dispatch coordination: `claude_sonnet_4_6`.

`claude_haiku_4_5` is acceptable for blocklist scans and syntactic validity
checks, but is not a default for any audit or synthesis path.

## Multi-turn handoff awareness

Hosts with limited context windows (NotebookLM, custom Gem, custom GPT)
should follow `packets/PROCEED.md` for the multi-turn handoff pattern.
The audit skill always operates on a single artifact at a time and returns
a single-file verdict. The research loop is checkpointed; a host with
limited context can resume from the last checkpoint without re-walking
the corpus.

## License

- Code, scripts, configuration files: Apache License 2.0 (see `LICENSE`).
- Documentation, SKILL.md bodies, references: CC-BY-4.0 (see
  `LICENSE-DOCS`).

Upstream attribution and incorporated patterns are listed in `NOTICES.md`.

## Citations

Core sources for this bundle, all Tier-1 (arXiv, official documentation,
auditable repo, institutional):

- AGENTS.md spec, Linux Foundation Agentic AI Foundation, agents.md
- Agent Skills spec, Anthropic, agentskills.io
- Outlines (grammar-constrained generation), arXiv:2305.14457,
  github.com/normal-computing/outlines, Apache-2.0
- LMQL (query language for LLMs), arXiv:2212.12610,
  github.com/eth-sri/lmql, Apache-2.0
- Microsoft Guidance (template-driven generation),
  github.com/microsoft/guidance, MIT
- Guardrails AI (output validation), github.com/guardrails-ai/guardrails,
  Apache-2.0
- Gorilla (API-constrained tool use), arXiv:2305.15334,
  github.com/ShishirPatil/gorilla, Apache-2.0
- SelfCheckGPT (zero-resource hallucination detection), arXiv:2303.08896,
  github.com/potsawee/selfcheckgpt, MIT
- Constitutional AI, arXiv:2212.08073, Anthropic

End AGENTS.md.
