# LIA Agent Setup Guide

## 🚀 Quick Start

Your LIA agent structure is ready! Here's what to do next:

### Step 1: Define Your Agent's Purpose
Edit `lia-agent.instructions.md` to describe:
- What your agent does
- Supported tasks (at least 3)
- What's out of scope
- Any knowledge sources or data access rules

**Keep instructions under 7900 characters**

### Step 2: Update Agent Metadata
Edit `agent.json` with:
- `name`: Your agent name (e.g., "LIA Agent")
- `description`: Brief description (max 200 characters)
- `prompts`: At least 6 example user requests (title + prompt pairs)

### Step 3: Validate Your Configuration
Run the validation script:
```powershell
pwsh -NoProfile -File '.github\skills\agent-metadata\scripts\Test-Agent.ps1' `
  -InstructionsPath 'lia-agent\lia-agent.instructions.md' `
  -AgentPath 'lia-agent\agent.json'
```

### Step 4: Use the Builder Profile (Optional)
When you're ready, load the "Generic Agent Builder" profile from:
```
.github/agents/generic-agent-builder.agent.md
```

---

## 📁 Your Agent Structure

```
lia-agent/
├── lia-agent.instructions.md          [Edit with your instructions]
├── agent.json                          [Edit with your metadata]
└── skills/                             [Optional: add custom skills here]
    └── (create subdirectories as needed)
```

---

## 📋 Checklist

- [ ] Define agent purpose in `lia-agent.instructions.md`
- [ ] Add at least 3 supported tasks
- [ ] Add out-of-scope statements
- [ ] Update `agent.json` with name and description
- [ ] Add at least 6 prompts to `agent.json`
- [ ] Run validation script
- [ ] Review validation results
- [ ] Ready to build!

---

## 🔗 Resources

- **Generic Agent Builder**: `.github/agents/generic-agent-builder.agent.md`
- **Instruction Creation Skill**: `.github/skills/copilot-instructions-creation/`
- **Metadata Synchronization**: `.github/skills/agent-metadata/`
- **Distribution Packaging**: `.github/skills/dist-maintenance/`

---

## 💡 Tips

1. **Keep instructions focused** - Stay under 7900 characters
2. **Use clear examples** - Provide concrete prompts users would send
3. **Define boundaries** - Be explicit about what's out of scope
4. **Validate early** - Run the validation script frequently
5. **Document dependencies** - List any external data sources or APIs

---

## 🎯 Next Steps

1. Fill in your instructions
2. Create meaningful prompts
3. Run validation
4. Use the Generic Agent Builder profile to manage your agent
5. Ready to deploy!

Good luck with your LIA agent! 🚀
