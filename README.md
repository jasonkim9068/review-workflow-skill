# Evidence Review

A Claude Code skill for turning a local Git diff into a short, evidence-backed review. It is manually invoked and has no integration, provider token, package dependency, or permission override.

## Install

Copy the entire [evidence-review folder](.claude/skills/evidence-review) to `.claude/skills/evidence-review/` in the repository you want to review, or to `~/.claude/skills/evidence-review/` for your personal projects. Start Claude Code in the target repository and run one of:

```text
/evidence-review
/evidence-review main
```

The default reviews staged and unstaged changes against `HEAD`. The optional local base ref includes branch changes from its merge base and current tracked working-tree changes. It does not fetch missing refs. Untracked filenames are noted, but not included unless explicitly requested. For staged-only review, ask Claude in plain language to limit the review to the staged snapshot.

For skill locations and invocation behavior, see the [Claude Code skills documentation](https://code.claude.com/docs/en/skills).

## What it checks

- **Correctness:** trace reachable changed behavior and explain the observable outcome.
- **Contract fit:** compare behavior with explicit requirements, callers, and tests; surface gaps rather than guessing requirements.
- **Operability:** check side effects, failure handling and rollout risks, and recommend safe verification without probing external systems.

A finding identifies the changed line, trigger, impact and a minimal correction. Unverified possibilities are questions, not findings. The review does not edit files, run project scripts, contact a remote, or post comments. Claude Code still applies its own normal permissions and provider data handling; this is not an offline execution tool or a sandbox. Use it only in repositories you are authorized to review with Claude.

## Example

[The fictional invoice fixture](examples/invoice-rounding.md) shows a change, its relevant invariant, and an example review that correctly distinguishes static evidence from tests that were not run.

## Structural check

Run `pwsh -NoProfile -File scripts/Test-Skill.ps1` with PowerShell 7. This checks the expected files, frontmatter and example references without invoking Claude or contacting a remote.
