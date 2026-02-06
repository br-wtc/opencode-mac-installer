# OpenCode macOS Installer 🚀

這個專案提供了一個簡單且詳細的腳本，用於在 macOS 上快速安裝 **OpenCode** (開源 AI 程式碼助理)。

## 📋 功能簡介
- 自動檢查 Homebrew 環境。
- 自動新增 `anomalyco/tap` 儲存庫。
- 一鍵安裝 OpenCode 及其相依套件 (`pcre2`, `ripgrep`)。
- 提供安裝後的設定指引。

## 🛠️ 安裝步驟

1. **下載腳本**
   你可以複製 `install_opencode.sh` 的內容，或者直接克隆此專案：
   ```bash
   git clone https://github.com/br-wtc/opencode-mac-installer.git
   cd opencode-mac-installer
   ```

2. **執行腳本**
   ```bash
   chmod +x install_opencode.sh
   ./install_opencode.sh
   ```

3. **設定 API Key**
   前往 [opencode.ai/auth](https://opencode.ai/auth) 取得金鑰後，在終端機執行：
   ```bash
   export OPENCODE_API_KEY="你的金鑰"
   ```

## 📖 常用指令
安裝完成後，你可以使用以下指令：
- `opencode run "任務描述"`: 執行 AI 編程任務。
- `opencode --version`: 查看版本。
- `ocf "任務描述"`: (若有設定別名) 使用免費模型執行任務。

## ⚖️ 授權聲明
本專案採用 [MIT License](LICENSE)。
