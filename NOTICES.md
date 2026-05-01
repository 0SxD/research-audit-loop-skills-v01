# NOTICES

Upstream attribution for research-audit-loop-skills. This bundle is
licensed Apache-2.0 for code and CC-BY-4.0 for documentation. The
sources below are referenced for inspiration, citation, or pattern
recognition. No source code from any of these projects is vendored.

## Specification sources

- **AGENTS.md spec**, Linux Foundation Agentic AI Foundation.
  Reference: agents.md.
  Used: bundle conformance to AGENTS.md root governance.

- **Agent Skills spec**, Anthropic. Reference: agentskills.io.
  License: Apache-2.0 / CC-BY-4.0.
  Used: SKILL.md frontmatter format (name, description, license,
  metadata, compatibility blocks).

## Output validation and constrained generation

- **Outlines**, github.com/normal-computing/outlines, Apache-2.0.
  Paper: arXiv:2305.14457, "Efficient Guided Generation for Large
  Language Models" (Brandon et al.).
  Used: cited as the reference implementation for grammar-constrained
  generation in `references/scope_limiting_libraries.md`.

- **LMQL**, github.com/eth-sri/lmql, Apache-2.0.
  Paper: arXiv:2212.12610, "LMQL: A Query Language for Large Language
  Models" (Beurer-Kellner et al.).
  Used: cited as the reference for query-language constrained decoding.

- **Microsoft Guidance**, github.com/microsoft/guidance, MIT.
  Paper: arXiv:2306.17660 (title slightly varies in literature).
  Used: cited as the reference for template-driven structured generation.

- **Guardrails AI**, github.com/guardrails-ai/guardrails, Apache-2.0.
  Paper: no canonical academic paper at the time of writing; cited
  as production-ready validation framework.
  Used: cited in `references/scope_limiting_libraries.md`.

- **Gorilla**, github.com/ShishirPatil/gorilla, Apache-2.0.
  Paper: arXiv:2305.15334, "Gorilla: Large Language Model Connected
  with Massive APIs" (Patil et al.).
  Used: cited as the reference for API-constrained tool use.

- **SelfCheckGPT**, github.com/potsawee/selfcheckgpt, MIT.
  Paper: arXiv:2303.08896, "SelfCheckGPT: Zero-Resource Black-Box
  Hallucination Detection for Generative Large Language Models"
  (Manakul et al.).
  Used: cited as the reference for zero-resource hallucination checks.
  The audit skill in this bundle is a different mechanism (a
  separate-family model receiving only the artifact) and does not
  depend on SelfCheckGPT internals.

- **Constitutional AI**, arXiv:2212.08073 (Bai et al.), Anthropic.
  Used: cited as conceptual lineage for principle-prepended scoring.

## Compound engineering pattern

- **Compound Engineering plugin**, github.com/EveryInc, MIT,
  attribution-only reference. The plan-execute-review-test loop
  shape echoes this pattern. No code copied.

## Empirical validation source

The audit skill was validated on a real workflow run on 2026-04-29.
A research synthesis was produced by `moonshotai/kimi-k2-thinking`
(via OpenRouter), and audited by `deepseek/deepseek-v4-pro` (via
OpenRouter). The audit caught two fabricated arXiv IDs, one likely
fabricated repository name, and incorrect command syntax in the
synthesizer's check plan. The verification log is paraphrased in
`references/audit_pattern_origin.md` with all session-internal
identifiers and API keys redacted.

## License

Apache-2.0 governs all code and shell scripts in this repository.
CC-BY-4.0 governs all Markdown documentation, including SKILL.md
bodies and references. Copyright 2026 0SxD.

End NOTICES.
