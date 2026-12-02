# LIA Agent source

This folder contains source material for a narrowly scoped LIA drafting assistant. The desired experience is direct SharePoint-agent creation and saving of a template-preserving DOCX covering every template item, plus metadata. These files do not configure or verify those runtime capabilities, permissions, approvals, reminders, or date gates.

## Files

- `lia-agent.instructions.md` — product behavior, grounding, scope and capability boundaries.
- `agent.json` — optional internal project metadata with proposed end-user prompts; not an M365 manifest or runtime configuration.
- `knowledge/lia-interview-and-template-mapping.md` — practical grouped interview and individual mapping for every question and decision field in the supplied sample template.
- `knowledge/lia-library-metadata-and-review.md` — proposed library metadata, lifecycle, views, mandatory review and security controls, including the conditions for any direct save. The proposal is not evidence that the tenant is configured.
- `knowledge/gdpr-guidance-legitimate-interests-sample-lia-template (1).docx` and `knowledge/Legitimate Interests Assessment (LIA) – Quick Guide.docx` — supplied source documents. Verify the approved template version and primary legal sources before relying on them.

## Validate source files

From the repository root, run the agent metadata validator with the LIA-specific paths:

```powershell
pwsh -NoProfile -File '.github\skills\agent-metadata\scripts\Test-Agent.ps1' `
  -InstructionsPath 'lia-agent\lia-agent.instructions.md' `
  -AgentPath 'lia-agent\agent.json'
```

The script checks instruction length and required JSON structure; it does not test behavior in Microsoft 365 or validate a tenant integration. Product instructions have a 7,900-character maximum; metadata descriptions have a 200-character maximum and proposed prompts must be grounded in supported behavior.

## Capability and review limits

The agent can prepare reviewable draft content based on provided facts and approved sources. It must distinguish questions addressed from questions answered: an Unknown is a flagged gap, never an answer. Human review is mandatory; the agent cannot determine or approve the final LI outcome. Create/save a DOCX or update metadata only if the actual agent runtime supports the action, the site and permissions are configured and authorized, the user reviewed question coverage and answer/gap statuses and explicitly confirmed the exact action, and success is verified. Otherwise provide reviewable content accounting for every item, report answers and gaps separately, and state that nothing was saved. Do not propose a Power Automate or JSON handoff. Do not claim current coverage or annual-review enforcement unless an actual configured runtime action and deterministic date gate are verified; instructions alone cannot enforce them.
