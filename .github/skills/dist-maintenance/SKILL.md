---
name: dist-maintenance
description: Build and verify agent client packages with bundled knowledge, refresh the dist setup README, and retain the latest three available versions. Use when asked to update dist, package the latest agent release, prepare client configuration files, or clean older generated releases.
---

# Maintain agent distribution packages

This is a **GitHub Copilot development skill**, not an M365 product skill.
Run from the repository root. Packaging is local; it does not install or deploy the agent.

## Inputs and boundaries

- Read the [product instructions](<../../../agents/<agent-name>/<agent-name>.instructions.md>),
  [metadata](<../../../agents/<agent-name>/agent.json>) and requested source changes.
  Use the instruction header's `vMAJOR.MINOR.PATCH` version.
- Inspect the worktree and existing `dist` contents. Preserve unrelated work.
  Do not invent a new version, historical releases or approved product behavior.
  If the declared version is older than the newest packaged version, resolve
  that mismatch before claiming to have packaged the latest release.
- Keep editable sources outside dist. Upload/deployment packages, including
  ZIPs, belong **only in dist**. Do not copy client inputs, raw CSVs, original
  readouts, secrets or development skills into product packages.
- A request to package does not authorize committing, pushing, installing,
  publishing or deploying. Do not perform those actions.

## Workflow

1. **Review sources and metadata.** Follow
   [agent-metadata](../agent-metadata/SKILL.md). Stop if approved
   instructions are missing, empty, ungrounded or over the character limit.
   Confirm approved prompts remain instruction-grounded.
   Do not change product behavior just to build a release.
2. **Validate before packaging.** Run:

   ```powershell
   pwsh -NoProfile -File '.github\skills\agent-metadata\scripts\Test-Agent.ps1'
   python -m unittest discover -s scripts -p "test_build_dist.py"
   ```

   Stop on errors; do not present stale packages as an updated release.
   Check skill YAML, relative resource links and required template/assets when
   their sources changed. Rebuild and visually review any editable templates
   only for an approved design change, not on every package refresh.
3. **Build through the existing helper**, not manual ZIP copying:

   ```powershell
   python scripts\build_dist.py
   ```

   The [packager](../../../scripts/build_dist.py) builds the declared version,
   verifies archive/source bytes, validates every existing release,
   retains the three highest available semantic versions, and refreshes
   [dist/README.md](../../../dist/README.md). Same-version builds replace that folder.
   Never nest an old ZIP inside a new one or create source-folder upload ZIPs.
4. **Inspect the result.** Each new or rebuilt version folder must contain exactly:

   - `<agent-name>.instructions.md`
   - Any approved agent skill ZIPs
   - `knowledge/`, with only byte-identical approved documentation copies
     (the agent-specific metadata file and skill YAML are **not** packaged)

   Every skill archive has `SKILL.md` at root and includes all referenced
   resources, including approved editable templates. The instruction copy
   must match its source byte-for-byte. Preserve approved documentation;
   copying knowledge does not authorize rewriting it.
   The packager uses explicit skill and knowledge allowlists: review them when
   approved skills or references change, and stop on missing or unexpected source files.
   Confirm no more than three verified release folders remain; fewer is valid
   when history is unavailable. Historical releases with other skill ZIPs, an older
   `agent.json`, a `VERSION_MANIFEST.txt` or a knowledge copy remain valid
   snapshots; do not backfill them with newer content.
5. **Check the handoff README.** It must link the actual newest retained release
   and describe metadata mapping from the source `agent.json`, skill uploads, knowledge/data/tool
   setup and the need for live verification. It must explicitly tell the client
   to copy the complete instruction file **in one operation into one Instructions
   field**, replacing the previous version, never splitting or truncating it.
   Tell clients to attach approved documentation from the same release's knowledge folder.
   Keep this guide at the dist root, outside the version folders.
   Update the generator in the packager if wording changes are needed; a direct
   edit to the generated README will be replaced on the next build.
6. **Finish with evidence.** Run `git --no-pager diff --check`. Report the
   packaged version, retained/deleted versions, validator counts and ZIP checks.
   Distinguish local package checks from live M365 behavior. If no older release
   existed, say none was deleted.

## Safe cleanup and failures

Use only the packager's verified retention mechanism. It sorts versions
numerically, not lexically or by modification time. It deletes only files of
verified older release directories (instructions, skill ZIPs, `agent.json`,
`VERSION_MANIFEST.txt` and allowlisted knowledge copies), removing the empty knowledge folder afterwards, never a recursive tree.
Unexpected files or subfolders, version mismatches, symlinks, missing sources and invalid
archives must stop the workflow; do not bypass the checks or delete unrelated
content to force a successful build.

## Example

Request: "Refresh dist with the latest agent package and remove older releases."

Expected outcome: validate current approved sources, rebuild their declared
version, refresh the one-block configuration guide, retain at most three
available releases, verify archive contents and report results. Do not fabricate
missing history, bump a version without a reason, or deploy the agent.
