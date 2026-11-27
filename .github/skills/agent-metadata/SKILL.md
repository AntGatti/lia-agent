---
name: agent-metadata
description: Refresh the agent name, description, and six or more instruction-grounded prompts in its agent.json. Use after agent behavior changes and before any requested commit.
---

# Synchronize agent metadata

This GitHub Copilot development skill maintains the agent's `agent.json`,
relative to the repository root (typically in `agents/<agent-name>/agent.json`).
It is the only agent-specific `agent.json`; it is not a GitHub skill registry, a developer
agent profile, or an M365 deployment manifest.

## Workflow

1. Read the final saved agent instruction source (typically
   `agents/<agent-name>/<agent-name>.instructions.md`), and any approved product skills it
   references. Inspect the worktree and, for a requested commit, the staged diff.
2. If instructions are missing, empty, or do not establish approved business
   behavior, stop synchronization and report exactly what is missing. Do not
   invent a meaning for the agent, capabilities, integrations, or six filler prompts.
   Preserve an explicitly unconfigured draft; do not claim it is ready to commit.
3. Derive a user-facing `name` and a truthful, nonempty `description` of at most
   **200 characters including spaces** from the approved instructions.
4. Generate or refresh at least **six distinct proposed prompts** under the
   top-level `prompts` array. Every item must contain a short nonempty `title`
   and a nonempty `prompt`. These are requests an end user would send to the
   M365 agent, not tasks for its GitHub Copilot builder.
5. Cover approved tasks and meaningful variations only. Map each prompt back to
   an instruction-supported capability during review. Remove prompts for
   capabilities that were removed. Do not imply permissions or actions beyond
   the instructions; do not invent features to reach six entries.
6. Save valid UTF-8 JSON with exactly the top-level fields `name`, `description`,
   and `prompts`. Do not add a skill registry, dependencies, implementation
   roadmap, or fictitious runtime configuration.

Shape of an individual entry (illustrative, not a completed agent prompt):

```json
{
  "title": "Short supported task",
  "prompt": "A concrete end-user request supported by the approved agent instructions."
}
```

## Validation and pre-commit gate

From the repository root, run the bundled
[validation script](scripts/Test-Agent.ps1):

```powershell
pwsh -NoProfile -File '.github\skills\agent-metadata\scripts\Test-Agent.ps1'
```

If a different instruction source was explicitly selected, pass
`-InstructionsPath '<actual path>'`. The script checks required files, nonempty
instructions, the 7900-character ceiling, JSON shape, the 200-character description
limit, and at least six distinct prompt/title pairs. Character counts use .NET
string length, including whitespace and line breaks (UTF-16 code units).
It validates but does not generate content or verify semantic grounding.

Review semantic consistency yourself. Report the source path, measured instruction
and description lengths, prompt count, and any missing live M365 validation.

Before any commit requested of Copilot:

- Refresh agent metadata from the final instructions, or explicitly confirm that
  already-current metadata remains consistent after development-only changes.
- Require the validation command to pass. Missing instructions or draft metadata
  block the commit; report the blocker rather than making up product behavior.
- If staging is authorized, include related metadata changes with the intended
  agent changes. Check that the staged instruction and metadata contents match
  what was validated; partial staging must not publish stale metadata.
- Re-run validation if either file changes before committing.
- Do not commit, push, publish, or install a Git hook without explicit authorization.

This is a Copilot workflow gate, not an installed Git hook. It cannot intercept
commits made outside Copilot.
