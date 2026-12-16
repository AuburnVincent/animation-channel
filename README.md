# 动画频道插件 (Animation Channel)

基于本地 `explainer-video`（`E:\VibeCoding\Antigravity\explainer-video`）引擎构建的动画频道生产插件，支持将**主题、文章文案或网页链接**转化为 **1080p 确定性代码动画视频（默认同时输出 16:9 横屏 + 9:16 竖屏双比例）**，并同步生成**抖音、微信视频号、YouTube（全英文）、B站**四平台爆款及高搜索流量发布文案包。

## 包含内容
- `skills/animation-channel/SKILL.md`：从输入解析（主题/文案/链接）、频道风格匹配（132 套模板）、留存率脚本与分镜、确定性 Three.js/Canvas 场景编写，到双比例 `readcheck` 质检、双比例 `-14 LUFS` MP4 渲染、四平台发布信息包（`references/platform-publish-guide.md`）与引擎/GitHub 同步更新的完整工作流。
- `studio/studio-app.html`：动画频道 Studio 面板前端（含 8 大系列 132 款纯代码风格完整目录与动图预览）。
- `scripts/sync.ps1`：一键更新上游 `explainer-video` 引擎，并将本插件仓库变更自动提交并推送到 GitHub。
- `rules/AGENTS.md`：引擎路径、确定性渲染、文本质检与输出目录规范。
