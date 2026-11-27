---
name: copilot-skill-creation
description: Create or revise SKILL.md workflows with valid YAML and kebab-case names. Use for GitHub Copilot development skills or approved M365 agent product skills, keeping the two targets separate.
---

# Create Copilot skills

Use this workflow from GitHub Copilot in VS Code. First establish which product
will consume the skill; sharing the Agent Skills file format does not install a
skill into both products.

## Select the destination

- **GitHub Copilot development skill:** use
  `.github\skills\<skill-name>\SKILL.md`. These skills help implement your agent.
- **Microsoft 365 agent product skill:** only when requested and supported by the
  approved agent requirements, use
  `agents\<agent-name>\skills\<skill-name>\SKILL.md` as its local source.
  This folder is not a GitHub Copilot discovery location. Installing into M365
  requires its supported upload or publishing workflow and appropriate access.

Do not create product skills merely because this development workflow is loaded.
Do not use `.github/copilot/skills`, a skill registry, or an `agent.json` per skill.

## Create or edit

1. Read existing requirements, related skills, and resources before editing.
   Define one workflow, its triggers, required inputs, output, and stop conditions.
2. Choose a unique lowercase kebab-case identifier of 1-64 characters, using
   letters, digits, and single hyphens. No leading, trailing, or doubled hyphens.
   The directory and YAML `name` must match exactly.
3. Create a file named exactly `SKILL.md`, beginning immediately with YAML
   frontmatter. `name` and `description` are required strings. The description
   must explain both the task and when to activate it (1-1024 characters under
   the Agent Skills specification; the agent metadata description has a separate
   200-character project limit).

```markdown
---
name: branding-asset
description: Create assets using approved brand guidelines. Use when asked to produce a branded asset from supplied requirements.
---

# Create a branding asset

1. Read the supplied brief, approved brand guidelines, and required output format.
2. Identify missing mandatory inputs before generating an asset.
3. Produce the requested asset within those guidelines; do not invent brand rules.
4. Verify the output against the brief and report any unresolved constraints.
```

The example illustrates file structure only; branding is not an assumed agent
capability.

4. Write executable procedural guidance, not just an expert persona or a tutorial
   for the user. Specify input validation, steps, outputs, failure handling,
   scope boundaries, and a representative example with an expected outcome.
5. Add `scripts`, `references`, or `assets` only if needed. Reference supporting
   resources using relative links from the skill. Keep the main file focused
   (under 500 lines recommended). Do not embed credentials or grant blanket tool
   pre-approval.
6. Preserve approved agent guardrails in product skills. A skill cannot expand the
   agent's business scope, data permissions, or authorized actions.

## Validate and hand off

- Parse the YAML, verify required strings, naming, matching folder, exact filename,
  a nonempty Markdown body, and all local resource links.
- For a development skill, verify it appears in VS Code's **Chat: Open
  Customizations** under **Skills**. In a new Copilot chat, request a representative
  task and inspect whether the expected skill loads and produces the required
  result. File validation alone is not proof of runtime activation.
- For an M365 skill, validate its supported format against current Microsoft
  guidance. If packaging for upload, put `SKILL.md` at the ZIP root, alongside its
  supporting files. Upload/install only with authorization, then test in M365.
- If agent behavior changes, run
  [agent-metadata](../agent-metadata/SKILL.md).
  Never replace agent conversation starters with development-tool prompts.

## References

- [GitHub Copilot skills](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills)
- [Agent Skills specification](https://agentskills.io/specification)
- [Microsoft Copilot skill creation and upload](https://support.microsoft.com/en-gb/microsoft-365-copilot/create-edit-skills-copilot)
