# skill-ai

Bộ skill cá nhân cho Claude Code, Codex, Gemini CLI và Antigravity: 1033 skill + 166 subagent, gom từ các repo bên dưới.

## Cài

```bash
git clone https://github.com/tien-giap29/skill-ai.git
cd skill-ai && bash install.sh
```

`install.sh` chép `skills/` vào `~/.claude/skills`, `~/.codex/skills`, `~/.gemini/skills`, `~/.gemini/antigravity/skills`, và `agents/` vào `~/.claude/agents`.

Công cụ (opencode, agent-desktop, sherlock, rea, OpenMausBot, remotion): `bash tools/install-tools.sh`
Tải nguyên các repo gốc: `bash tools/clone-repos.sh`

## Nguồn (tiền tố trong tên skill)

| Mảng | Tiền tố | Repo gốc |
|---|---|---|
| Skill tài khoản Claude | không tiền tố, `sales-`, `marketing-`, `small-business-`, `finance-`, `data-`, `operations-`, `productivity-`, `intuit-quickbooks-` | Claude (plugin) |
| Marketing | `mkt-` | coreyhaines31/marketingskills |
| Marketing | `cogny-`, `eric-`, `bw-`, `zubair-`, `brief-` | cognyai/claude-code-marketing-skills, ericosiu/ai-marketing-skills, BrianRWagner/ai-marketing-claude-code-skills, zubair-trabzada/ai-marketing-claude, guyaga/brief |
| Brand | `brand-`, `cofoundy-` | arnabbagxd/brand-building-skills, cofoundy/brand-skills |
| Chiến lược, kinh doanh | `biz-`, `startup-`, `wondel-` | alirezarezvani/claude-skills, ferdinandobons/startup-skill, wondelai/skills |
| Chiến lược gia | `strat-`, `mck-`, `jez-`, `eg-`, `amp-` | aapersh/strategy-skills-for-claude, sruthir28/enterprise-ai-skills, jezweb/claude-skills, ericgandrade/claude-superskills, amplitude/builder-skills |
| Web app | `sp-`, `addy-`, `vercel-`, `mp-`, `pedro-`, `supabase-`, `firebase-`, `cf-` | obra/superpowers, addyosmani/agent-skills, vercel-labs/agent-skills, mattpocock/skills, pedronauck/skills, supabase/agent-skills, firebase/agent-skills, cloudflare/skills |
| Tiết kiệm token | `caveman*`, `ponytail*` | JuliusBrussee/caveman, DietrichGebert/ponytail |
| Thiết kế UI | `impeccable`, `ui-ux-pro-max`, `uiux-`, `anthropic-` | pbakaus/impeccable, nextlevelbuilder/ui-ux-pro-max-skill, anthropics/skills |
| Video | `remotion-`, `hyperframes*` | remotion-dev/skills, heygen-com/hyperframes |
| Nghiên cứu, viết | `last30days`, `humanizer`, `anatomy` | mvanhorn/last30days-skill, blader/humanizer, wheresryan22/anatomy |
| Tự động hoá | `n8n-`, `n8nio-`, `composio-`, `llmapps-`, `agent-desktop*` | czlonkowski/n8n-skills, n8n-io/skills, ComposioHQ/awesome-claude-skills, Shubhamsaboo/awesome-llm-apps, vercel-labs/agent-desktop |
| Subagent | `agents/` | VoltAgent/awesome-claude-code-subagents |

Mỗi skill giữ nguyên license của repo gốc. Tên skill đã được thêm tiền tố để tránh trùng.

## Gỡ một nhóm

```bash
for d in ~/.claude/skills ~/.codex/skills ~/.gemini/skills ~/.gemini/antigravity/skills; do rm -rf "$d"/biz-*; done
```
