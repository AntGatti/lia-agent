# Agent development

This repository contains source artifacts for a Copilot or Copilot Studio agent.
Do not infer an agent's business capabilities from its name alone.
Keep product instructions separate from GitHub Copilot development instructions.

For agent implementation, use [Agent Builder](agents/generic-agent-builder.agent.md)
and the matching skills in `.github/skills`. The only agent metadata file is
the agent-specific `agent.json`; it is not a skill registry or deployment manifest.

After agent behavior changes and before any commit requested of Copilot, follow
[agent-metadata](skills/agent-metadata/SKILL.md): refresh the name,
description (maximum 200 characters), and at least six instruction-grounded
end-user prompts, then run its validator. Product instructions must not exceed
7900 characters including spaces and line breaks. Missing approved instructions
or failed validation block the commit; do not invent behavior or filler prompts.
Verify that staged instruction and metadata content match the validated files.

Do not commit, push, publish, or deploy unless explicitly requested.

For client packaging and release cleanup, follow
[dist-maintenance](skills/dist-maintenance/SKILL.md). Use the existing
packager to refresh the dist setup guide and retain the latest three available
versions. Keep deployment ZIPs only in dist, separate from editable sources.
Include approved knowledge copies inside each new or rebuilt release folder;
preserve documentation and keep historical release snapshots unchanged.
