#!/usr/bin/env bash
# Cài các CÔNG CỤ (không phải skill) từ ảnh: opencode, agent-desktop, sherlock, rea, OpenMausBot, remotion
# Mỗi công cụ hỏi y/n trước khi cài.
ask(){ read -p "$1 [y/N] " a; [ "$a" = "y" ] || [ "$a" = "Y" ]; }
need(){ command -v "$1" >/dev/null 2>&1; }

if ! need node; then
  echo "Chưa có Node.js. Cài trước: sudo apt install -y nodejs npm  (hoặc dùng nvm)"
fi

# 1. opencode (anomalyco/opencode) - agent lập trình trong terminal, dùng model nào cũng được
ask "Cài opencode?" && curl -fsSL https://opencode.ai/v2/install | bash

# 2. agent-desktop (vercel-labs) - cho agent bấm/gõ trong app trên máy
ask "Cài agent-desktop (npm -g)?" && npm install -g agent-desktop

# 3. sherlock - dò một username trên hơn 400 mạng xã hội
if ask "Cài sherlock (pipx)?"; then
  need pipx || sudo apt install -y pipx
  pipx install sherlock-project && pipx ensurepath
fi

# 4. rea (morluto) - CLI + MCP dịch ngược ứng dụng; setup tự hỏi agent nào cần cài
ask "Cài rea (npx rea-agents setup)?" && npx rea-agents setup

# 5. OpenMausBot - app chat nhiều bot AI (bản .deb cho Ubuntu/Linux Mint)
if ask "Cài OpenMausBot (.deb)?"; then
  f="$(mktemp -d)/OpenMausBot-amd64.deb"
  curl -fL -o "$f" https://github.com/milind-soni/OpenMausBot/releases/latest/download/OpenMausBot-amd64.deb && sudo apt install -y "$f"
fi

# 6. remotion - không cài global; tạo dự án video mới trong thư mục hiện tại
ask "Tạo dự án Remotion mới ngay bây giờ (npx create-video@latest)?" && npx create-video@latest

echo "Xong. Mở terminal mới để PATH cập nhật."
