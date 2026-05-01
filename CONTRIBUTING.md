# CONTRIBUTING

Pull requests and issues welcome.

## Before opening a PR

1. Run `bash scripts/verify_self.sh`. The gate must pass.
2. Confirm no em dashes or en dashes in any file you touched.
3. Confirm no API keys, no personal-path leaks, no internal codenames.
4. Confirm any new SKILL.md follows agentskills.io frontmatter format.
5. Update `registry.yaml` if you added a skill.
6. Update `CHANGELOG.md` under [Unreleased].

## SKILL.md format

Every skill lives at `skills/<skill_name>/SKILL.md` and starts with
YAML frontmatter:

```
---
name: <kebab-case-name>
description: >
  Plain-English description, 50 to 200 words. Lead with WHEN to use the
  skill (trigger phrases, conditions). Include WHAT it does and WHAT it
  produces.
license: Apache-2.0
metadata:
  version: 0.1.0
  category: <governance | research | audit | publish | etc>
compatibility:
  hosts: [claude-code, codex-cli, cursor, aider, continue-dev,
          notebooklm, claude-project, custom-gem, custom-gpt]
  models: [<list of supported model_type identifiers>]
---

# <skill_name>

<body>
```

## Citation policy

Every claim about a third-party tool, library, paper, or repository
must cite a Tier-1 source: arXiv ID, official documentation URL,
auditable open-source repository, or institutional report. No blogs
as primary citation. Direct quotes are capped at 14 words, in
quotation marks, with citation. Default to paraphrasing.

## Verdict authority

Pull requests are reviewed by the repo maintainers, but the architect
(repo owner) is the only authority that can issue a release verdict
or merge a change to `skills/`. Sub-agent reviews are advisory.
