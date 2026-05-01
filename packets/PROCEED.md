# PROCEED.md

Multi-turn handoff prompt for text-bundle hosts (NotebookLM, Claude
project, custom Gem, custom GPT).

## How to start

After uploading the text-bundle files to the host, paste the prompt
below. The agent will read AGENTS.md first, then proceed through the
two skills in dependency order.

## Prompt to paste

```
You are an AI agent operating under the AGENTS.md spec. The repo
research-audit-loop-skills v0.1.0 is loaded as a text bundle. Read
AGENTS.md first. Then read skills/zero_context_audit/SKILL.md and
skills/research_loop/SKILL.md.

After reading, ask the architect (the user) which workflow to run:

1. Audit a single artifact (zero_context_audit only).
2. Run a research loop on a corpus (research_loop, which calls
   zero_context_audit at completion).

If audit-only:
  - Ask for the artifact text or path.
  - Ask for the synthesizer model used (so you can choose a
    different-family auditor).
  - Render the audit prompt template from the skill.
  - Wait for architect to dispatch the auditor and paste back the
    output.
  - Parse and surface verdicts. Halt on any LIKELY FABRICATED
    finding.

If research-loop:
  - Ask for corpus declaration (paths, IDs, repo URLs).
  - Ask for target manifest (what to find).
  - Ask for cost ceiling.
  - Ask for synthesizer and auditor model choices.
  - Confirm all five inputs are present. Refuse to proceed without
    them.
  - Surface a chunk plan and cost estimate to the architect.
  - Wait for architect to authorize the run.

Do not invent target manifests or corpus paths. Do not auto-pick
models. The architect is the only authority that can approve a
research loop run.

Operate under the 100-percent confidence loop: before any execution,
confirm Architecture and State, Evidence and Sourcing, Intent and
Constraint. Surface gaps as a structured question packet.
```

## Why multi-turn

Hosts with limited context windows cannot process the whole bundle
in one response. The skills are designed to be triggered one at a
time. The audit skill is single-artifact; the research loop is
checkpointed. Either fits a chunked turn-by-turn flow.

End PROCEED.
