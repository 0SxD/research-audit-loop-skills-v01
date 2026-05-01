> **Status: Evaluation window (private under 0SxD).** This repository is staged
> for evaluation review. License terms in LICENSE govern; contents may move,
> change, or be withdrawn. See LICENSE before any use.

# research-audit-loop-skills

Two composable skills for compound research workflows:

1. **zero_context_audit** checks any synthesis output (research report, plan,
   code generation) for fabrications using a different-family model spawned
   with no parent context.
2. **research_loop** walks a named corpus overnight to find specific items
   defined in a target manifest. Pairs with the audit skill for verification.

Conformant to the AGENTS.md spec (Linux Foundation Agentic AI Foundation) and
the Agent Skills spec (Anthropic, agentskills.io).

## Status

v0.1.0. First public ship. Apache-2.0 for code, CC-BY-4.0 for documentation.
See `LICENSE` and `LICENSE-DOCS`.

## What it does

Compound research workflows fail in one of two ways. The synthesizer
hallucinates citations, repos, or commands. The traversal misses items
that a more careful pass would find. This bundle addresses both:

- The audit skill catches fabrications. A different-family model receives
  only the artifact and a structured rubric. It marks each citation,
  repo, and command as VERIFIED, WRONG, UNVERIFIABLE, or LIKELY
  FABRICATED. No hand-waving.
- The research loop walks a corpus with a target manifest, dispatches
  cheap routed models for chunked synthesis, checkpoints to disk between
  chunks, and produces a deduplicated finding list with provenance.
  Built to run overnight on a cost ceiling.

Both skills assume an OpenRouter shell-out dispatch path is available.
The bundle ships a reference implementation at
`references/dispatch_via_or.md` that any host can adapt.

## How to use

### Track A1, GitHub repo (Claude Code, Codex, Cursor, Aider, Continue.dev)

```
git clone https://github.com/0SxD/research-audit-loop-skills.git
cd research-audit-loop-skills
bash scripts/verify_self.sh
```

Open the repo in your AI coding environment. The agent reads `AGENTS.md`
on its own and proceeds through the skills.

### Track A2, text bundle (NotebookLM, Claude project, custom Gem, custom GPT)

```
cd research-audit-loop-skills
bash scripts/pack_text_bundle.sh
```

Output: `dist/research-audit-loop-skills-v0.1.0-text-bundle.zip`. Drag and
drop into your host. Then paste the prompt from `packets/PROCEED.md` to
start the multi-turn setup.

## Quick start: zero_context_audit

```
1. Place the artifact to audit at <path>.
2. Choose an auditor model from a different family than the synthesizer.
3. Render the audit prompt template from skills/zero_context_audit/SKILL.md.
4. Dispatch the auditor with prompt + artifact. Capture clean text output.
5. Parse the output: CHECK 1, CHECK 2, ..., OVERALL FINDINGS.
6. Halt the workflow if any item is marked LIKELY FABRICATED.
```

## Quick start: research_loop

```
1. Define a target manifest at packets/<workstream>/targets.yaml.
   Each target has: id, description, exemplar, accept criteria, reject criteria.
2. Define the corpus: filesystem path, document IDs, repo URLs, or
   knowledge base IDs.
3. Run scripts/run_research_loop.sh (deferred to v0.2.0; see SKILL.md spec).
4. Loop dispatches synthesizer per chunk, audits per chunk, checkpoints
   findings to packets/<workstream>/findings.jsonl.
5. On completion, audit the consolidated findings file with
   zero_context_audit.
```

## Citations

This bundle composes (does not copy) from the following Tier-1 sources:

- agents.md, Linux Foundation Agentic AI Foundation.
- agentskills.io, Anthropic.
- Outlines, arXiv:2305.14457, github.com/normal-computing/outlines.
- LMQL, arXiv:2212.12610, github.com/eth-sri/lmql.
- Guidance, github.com/microsoft/guidance.
- Guardrails AI, github.com/guardrails-ai/guardrails.
- Gorilla, arXiv:2305.15334, github.com/ShishirPatil/gorilla.
- SelfCheckGPT, arXiv:2303.08896, github.com/potsawee/selfcheckgpt.
- Constitutional AI, arXiv:2212.08073, Anthropic.

Full upstream lineage in `NOTICES.md`.

## License

Code: Apache-2.0. Documentation: CC-BY-4.0. Copyright 2026 0SxD.

## Contributing

See `CONTRIBUTING.md`. Pull requests and issues welcome. The repo runs
`scripts/verify_self.sh` on every push and PR; the gate must pass before
merge.

## Versioning

SemVer 2.0.0 plus Conventional Commits. Annotated tags.

End README.
