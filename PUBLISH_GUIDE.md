# Publishing LIA Agent to Copilot Studio

## ✅ Completed: Repository Setup
- [x] Migrated from `master` to `main` branch
- [x] Set `main` as default branch on GitHub
- [x] Repository is clean and ready

## 📋 Next: Publish to Copilot Studio

Your LIA Agent source code is ready. To publish it to Copilot Studio, follow these steps:

### Option 1: Using VS Code Copilot Studio Extension (Recommended)

1. **Install the extension** (if not already installed):
   - Open VS Code
   - Go to Extensions (Ctrl+Shift+X)
   - Search for "Copilot Studio"
   - Install `ms-copilotstudio.vscode-copilotstudio`

2. **Open the agent folder**:
   - File → Open Folder
   - Select: `C:\Users\ant.gatti\source\repos\AntGatti (GHE)\ferrero-lia\lia-agent`

3. **Sign in to Copilot Studio**:
   - The extension will prompt for authentication
   - Sign in with your Microsoft account

4. **Create or clone the agent**:
   - If the agent already exists in Copilot Studio:
     - Use the extension to clone it (this will download the .mcs config)
     - Push your local changes: Command Palette → "Copilot Studio: Push"
   - If this is a new agent:
     - The extension will guide you through creating it in Copilot Studio

5. **Publish the agent**:
   - Command Palette → "Copilot Studio: Publish"
   - Confirm the publication

### Option 2: Using CLI Commands

If you have `node` installed and the manage-agent bundle available:

```bash
# 1. List your Copilot Studio environments
node manage-agent.bundle.js list-envs --tenant-id "<your-tenant-id>"

# 2. Clone the existing agent (if it exists)
node manage-agent.bundle.js clone \
  --workspace ".\lia-agent" \
  --url "https://copilotstudio.microsoft.com/environments/<envId>/bots/<botId>/overview"

# 3. Push your changes
node manage-agent.bundle.js push \
  --workspace ".\lia-agent" \
  --tenant-id "<tenant-id>" \
  --environment-id "<env-id>" \
  --environment-url "<env-url>" \
  --agent-mgmt-url "<mgmt-url>"

# 4. Publish to make it live
node manage-agent.bundle.js publish \
  --workspace ".\lia-agent" \
  --tenant-id "<tenant-id>" \
  --environment-url "<env-url>"
```

## 📝 Agent Details

- **Name**: LIA Agent
- **Description**: Automates GDPR Legitimate Interest Assessments, guiding privacy teams through structured assessment processes and generating compliance documentation.
- **Location**: `lia-agent/`
- **Instructions**: `lia-agent/lia-agent.instructions.md`
- **Metadata**: `lia-agent/agent.json`

## ⚙️ Prerequisites

1. **Copilot Studio access** - You need a Power Platform environment with Copilot Studio
2. **Azure AD account** - Microsoft work or school account
3. **VS Code Extension** (recommended) - For the easiest publishing workflow
4. **Environment details** (if using CLI):
   - Tenant ID
   - Environment ID
   - Environment URL
   - Agent Management URL

## 🔍 Need Help?

- Check the agent instructions: `lia-agent/lia-agent.instructions.md`
- Review agent metadata: `lia-agent/agent.json`
- Official docs: https://learn.microsoft.com/en-us/microsoft-cloud/copilot-studio/

---

**Branch Status**: ✅ main (default)
**Repository**: Clean and ready for publishing
