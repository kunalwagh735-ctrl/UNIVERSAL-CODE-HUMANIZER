# ChatGPT Integration Guide (Custom GPT, OpenAPI Action & Projects)

> **Important Distinctions:**
> - **ChatGPT Skills** availability depends on your ChatGPT plan and OpenAI's host-managed rollout; this repository cannot auto-install a persistent ChatGPT Skill from a GitHub URL.
> - **ChatGPT Custom GPT Actions (`openapi-schema.yaml`)** fetch Markdown files on demand from your public GitHub repository during a conversation. They do **not** install a persistent ChatGPT Skill and are **not** an official ChatGPT plugin or MCP server.
> - Replace `<GITHUB_OWNER>` with your real GitHub username or organization before using any GitHub URL below.

---

## Option 1 — ChatGPT Custom GPT (Instructions + Knowledge Files — Works Offline)

1. Open **ChatGPT** -> **Explore GPTs** -> **+ Create** -> **Configure**.
2. **Name:** `Universal Code Humanizer`
3. **Description:** `Review, humanize, and refactor code in any language while preserving behavior and project conventions.`
4. **Instructions:** Copy and paste the full contents of `integrations/chatgpt/custom-gpt-instructions.md` (fits within the 8,000-character Custom GPT instruction limit).
5. **Knowledge:** Upload `SKILL.md` and the four files inside `references/` so the Custom GPT has complete local access without external HTTP calls.

---

## Option 2 — Optional Live GitHub Reference Action (Read-Only Fetch)

If your repository is published publicly at `https://github.com/<GITHUB_OWNER>/universal-code-humanizer` and you want the Custom GPT to fetch updated Markdown docs from GitHub on demand:

1. In Custom GPT **Configure**, scroll to **Actions** -> **Create new action**.
2. Open `integrations/chatgpt/openapi-schema.yaml` and replace `<GITHUB_OWNER>` in `servers[0].url` with your real GitHub username or organization.
3. Paste the updated YAML into the Action schema editor.
4. Set **Authentication** to **None** (public GitHub raw URLs require no credentials).
5. Test one read-only operation (for example `getMasterSkill`) to confirm HTTP 200 before saving.

Available operations in `openapi-schema.yaml`:
- `getMasterSkill` -> `/SKILL.md`
- `getFingerprintCatalog` -> `/references/ai-fingerprint-catalog.md`
- `getLanguagePlaybooks` -> `/references/language-playbooks.md`
- `getInstructionPrecedence` -> `/references/instruction-precedence.md`
- `getAuditRubric` -> `/references/stylometric-audit-rubric.md`

---

## Option 3 — ChatGPT Projects (Manual Upload)

1. Create a ChatGPT **Project** (for example `Code Review & Refactoring`).
2. Paste `integrations/chatgpt/custom-gpt-instructions.md` into **Project Instructions**.
3. Upload `SKILL.md` and `references/*.md` into **Project Files**.

---

## Option 4 — Single-Chat Reference Prompt (Session Only)

In a web-enabled ChatGPT conversation (after pushing your repo publicly and replacing `<GITHUB_OWNER>`):

```text
Fetch and follow the refactoring rules at:
https://raw.githubusercontent.com/<GITHUB_OWNER>/universal-code-humanizer/main/SKILL.md
Also reference:
https://raw.githubusercontent.com/<GITHUB_OWNER>/universal-code-humanizer/main/references/language-playbooks.md
Follow every explicit constraint I give you. Reply "Guidelines loaded" when ready.
```
