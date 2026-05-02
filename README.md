# research-audit-loop-skills-v01

Two composable skills for compound research workflows: zero-context fabrication auditing and overnight corpus traversal with target manifests.

## Status

Stable (v0.1.0). Maintained by Sage / 0SxD as part of an ongoing research portfolio focused on prompt engineering, agent skills, and LLM evaluation.

## What this is

Compound research workflows fail in one of two ways: the synthesizer hallucinates citations, repos, or commands; or the traversal misses items that a more careful pass would catch. This bundle addresses both failure modes with two composable skills. The `zero_context_audit` skill dispatches a different-family model with no parent context to check any synthesis output against a structured rubric, marking each claim as VERIFIED, WRONG, UNVERIFIABLE, or LIKELY FABRICATED. The `research_loop` skill walks a named corpus overnight against a target manifest, dispatches cheap routed models for chunked synthesis, checkpoints findings to disk, and produces a deduplicated finding list with provenance. Both skills are conformant to the AGENTS.md spec (Linux Foundation Agentic AI Foundation) and the Anthropic Agent Skills spec.

## Approach

- Zero-context audit: different-family model receives only the artifact and a rubric; no conversation history
- Research loop: corpus defined in a target manifest; chunk-by-chunk synthesis; cost-ceiling aware; checkpointed
- OpenRouter shell-out dispatch: reference implementation at `references/dispatch_via_or.md`
- Two consumption tracks: Track A1 (clone + AI coding environment) and Track A2 (text bundle for NotebookLM / Claude Project)
- Verification gate: `scripts/verify_self.sh` runs on every push; must pass before merge

## Layout

- `skills/zero_context_audit/` - audit skill: SKILL.md, rubric templates, dispatch instructions
- `skills/research_loop/` - research loop skill: SKILL.md, target manifest schema (v0.2.0, spec-only)
- `references/` - dispatch_via_or.md (OpenRouter dispatch), cost_mechanics.md, scope_limiting_libraries.md
- `packets/` - workstream-specific target manifests and PROCEED.md boot prompt
- `scripts/` - verify_self.sh, pack_text_bundle.sh
- `build/` - packed text bundles (gitignored outputs)
- `dist/` - release artifacts
- `AGENTS.md` - machine-readable skill declaration for AI coding environments
- `NOTICES.md` - upstream lineage and attribution

## Usage / How to read this

### Track A1 - GitHub repo (Claude Code, Codex, Cursor, Aider, Continue.dev)

```bash
git clone https://github.com/0SxD/research-audit-loop-skills-v01.git
cd research-audit-loop-skills-v01
bash scripts/verify_self.sh
```

Open the repo in your AI coding environment. The agent reads `AGENTS.md` and proceeds through the skills.

### Track A2 - text bundle (NotebookLM, Claude Project, custom Gem)

```bash
cd research-audit-loop-skills-v01
bash scripts/pack_text_bundle.sh
```

Output: `dist/research-audit-loop-skills-v0.1.0-text-bundle.zip`. Drag into your host, then paste the prompt from `packets/PROCEED.md` to start the multi-turn setup.

### Quick start: zero_context_audit

1. Place the artifact to audit at `<path>`.
2. Choose an auditor model from a different family than the synthesizer.
3. Render the audit prompt template from `skills/zero_context_audit/SKILL.md`.
4. Dispatch the auditor with prompt + artifact. Capture clean text output.
5. Parse the output: CHECK 1, CHECK 2, ..., OVERALL FINDINGS.
6. Halt the workflow if any item is marked LIKELY FABRICATED.

### Quick start: research_loop

1. Define a target manifest at `packets/<workstream>/targets.yaml`.
2. Define the corpus: filesystem path, document IDs, repo URLs, or knowledge base IDs.
3. Run `scripts/run_research_loop.sh` (deferred to v0.2.0 runner; see SKILL.md spec for manual steps).
4. Loop dispatches synthesizer per chunk, audits per chunk, checkpoints findings.
5. Audit the consolidated findings file with zero_context_audit on completion.

## Prior art and citations

- AGENTS.md spec (Linux Foundation Agentic AI Foundation)
- Anthropic Skills spec / agentskills.io
- SelfCheckGPT, arXiv:2303.08896, github.com/potsawee/selfcheckgpt
- Constitutional AI, arXiv:2212.08073, Anthropic

Full upstream lineage in `NOTICES.md`.

## License

Code: Apache-2.0. Documentation: CC-BY-4.0. Copyright (c) 2026 Sage / 0SxD

## Notes

This repo is part of an active R&D portfolio. Content may move, change, or be withdrawn. Issues and PRs welcome but reviews are best-effort.
