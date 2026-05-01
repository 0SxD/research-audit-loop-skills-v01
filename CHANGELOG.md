# CHANGELOG

Format follows Keep a Changelog 1.1.0. SemVer 2.0.0.

## [Unreleased]

- TBD: scripts/run_research_loop.sh and accompanying Python runner.
  Spec is in `skills/research_loop/SKILL.md`. Code generation deferred
  to v0.2.0 to allow architect to confirm corpus shape and target
  manifest format on a real workstream first.

## [0.1.0] 2026-04-29

### Added

- Initial bundle scaffold conformant to AGENTS.md and agentskills.io.
- `skills/zero_context_audit/SKILL.md`: auditor pattern with prompt
  template and output schema. Empirically validated on a Kimi-k2-thinking
  research report audited by DeepSeek-v4-pro; the audit caught two
  fabricated arXiv IDs, one likely-fabricated repo, and the synthesizer
  drift in tool-command syntax.
- `skills/research_loop/SKILL.md`: spec for overnight corpus traversal
  with target manifest, chunked dispatch, checkpointing, and
  audit-on-completion.
- `references/audit_pattern_origin.md`: paraphrased account of the
  empirical run that produced this bundle, with all internal codenames
  and API keys redacted.
- `references/scope_limiting_libraries.md`: DeepSeek-audited list of
  Tier-1 libraries for output validation and constrained generation.
- `references/dispatch_via_or.md`: reference description of the
  shell-out dispatch pattern (OpenAI-skin curl) that both skills assume.
- `references/cost_mechanics.md`: when to dispatch vs do inline.
- `scripts/verify_self.sh`: privacy and conformance gate.
- `build/PRIVACY_BLOCKLIST.md`: blocklist source for the gate.
