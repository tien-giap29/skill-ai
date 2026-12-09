#!/usr/bin/env bash
# Tải nguyên các repo skill về ~/Downloads/claude-skills/repos (cập nhật: chạy lại script)
cd "$(dirname "$0")"; mkdir -p repos; cd repos
for r in coreyhaines31/marketingskills alirezarezvani/claude-skills czlonkowski/n8n-skills obra/superpowers addyosmani/agent-skills vercel-labs/agent-skills anthropics/skills \
 ComposioHQ/awesome-claude-skills mattpocock/skills sickn33/antigravity-awesome-skills affaan-m/ECC Shubhamsaboo/awesome-llm-apps BrianRWagner/ai-marketing-claude-code-skills \
 cognyai/claude-code-marketing-skills n8n-io/skills jeremylongshore/claude-code-plugins-plus-skills karanb192/awesome-claude-skills ComposioHQ/awesome-codex-skills \
 VoltAgent/awesome-claude-code-subagents hesreallyhim/awesome-claude-code VoltAgent/awesome-agent-skills ericosiu/ai-marketing-skills zubair-trabzada/ai-marketing-claude \
 arnabbagxd/brand-building-skills cofoundy/brand-skills ferdinandobons/startup-skill wondelai/skills guyaga/brief supabase/agent-skills firebase/agent-skills cloudflare/skills pedronauck/skills \
 anomalyco/opencode nextlevelbuilder/ui-ux-pro-max-skill sherlock-project/sherlock wheresryan22/anatomy remotion-dev/remotion remotion-dev/skills mvanhorn/last30days-skill morluto/rea milind-soni/OpenMausBot blader/humanizer heygen-com/hyperframes vercel-labs/agent-desktop DietrichGebert/ponytail pbakaus/impeccable aapersh/strategy-skills-for-claude sruthir28/enterprise-ai-skills jezweb/claude-skills ericgandrade/claude-superskills amplitude/builder-skills JuliusBrussee/caveman; do
  d="${r//\//_}"
  if [ -d "$d/.git" ]; then echo "Cập nhật $r"; git -C "$d" pull -q --ff-only; else echo "Tải $r"; git clone -q --depth 1 "https://github.com/$r" "$d"; fi
done
echo "Xong: $(ls | wc -l) repo trong $(pwd)"
