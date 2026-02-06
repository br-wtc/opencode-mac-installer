#!/bin/bash

# OpenCode macOS Installer Script
# Created for Br by 小白 (OpenClaw Assistant)
# Date: 2026-02-07

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=======================================${NC}"
echo -e "${BLUE}    OpenCode macOS 快速安裝腳本        ${NC}"
echo -e "${BLUE}=======================================${NC}"

# 1. 檢查是否安裝 Homebrew
if ! command -v brew &> /dev/null; then
    echo -e "${RED}錯誤: 尚未偵測到 Homebrew。${NC}"
    echo "請先執行以下指令安裝 Homebrew："
    echo '/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
    exit 1
fi

echo -e "${GREEN}[1/3] 偵測到 Homebrew，準備安裝 OpenCode...${NC}"

# 2. 新增 Tap 並安裝
echo -e "${BLUE}正在執行 brew tap anomalyco/tap...${NC}"
brew tap anomalyco/tap

echo -e "${BLUE}正在執行 brew install opencode...${NC}"
brew install opencode

# 3. 驗證安裝結果
if command -v opencode &> /dev/null; then
    VERSION=$(opencode --version)
    echo -e "${GREEN}[2/3] OpenCode 安裝成功！版本: $VERSION${NC}"
else
    echo -e "${RED}錯誤: 安裝似乎失敗了。請手動檢查 brew 錯誤訊息。${NC}"
    exit 1
fi

# 4. 提醒設定 API Key
echo -e "${GREEN}[3/3] 安裝完成！最後一步設定：${NC}"
echo -e "請執行以下指令來設定你的 API Key (請將 'YOUR_KEY' 替換為實際金鑰):"
echo -e "${BLUE}export OPENCODE_API_KEY=\"YOUR_KEY\"${NC}"
echo ""
echo "設定完成後，輸入 'opencode run \"Say hi\"' 即可開始使用。"
echo -e "${BLUE}=======================================${NC}"
