---
name: animation-channel
description: >-
  End-to-end animation channel producer powered by the explainer-video engine.
  Use when the user provides a topic, pasted content/script, or URL/link and wants to produce a 1080p animated explainer video or Short (16:9 or 9:16) with matched channel visual style, narration, captions, Foley SFX, QA, and MP4 rendering.
---

# Animation Channel Producer (`animation-channel`)

Turn any **topic**, **pasted content/script**, or **URL/link** into a broadcast-grade **1080p MP4 animation** using the local `explainer-video` engine (`E:\VibeCoding\Antigravity\explainer-video`).

## Workflow

### 1. Ingest Input & Generate Top-Tier Viral Script First
Before selecting a visual style or writing any animation code, **always** run the universal copywriting workflow in `references/viral-script-prompt.md` first:
1. Accept any of three input modes (or a combination):
   - **Topic / Idea**: Research verified facts, counterintuitive angles, and hidden mechanisms.
   - **Pasted Content / Script**: Either use as raw source material to rewrite into the 5-beat viral skeleton, or as a reference transcript to deconstruct and rebuild around a new topic (zero sentence copying).
   - **URL / Link**: Fetch and extract the core thesis, key facts, and narrative beats (as raw source material or as a reference viral video/article whose pacing skeleton is extracted).
2. Confirm or infer:
   - **Aspect Ratio**: **Always generate BOTH `16:9` (1920×1080) AND `9:16` (1080×1920) by default** on every video run (unless the user explicitly requests only a single ratio).
   - **Language**: Match the user's language (`zh` or `en`) for narration, on-screen typography, and captions.
3. **Apply the 5-Beat Viral Skeleton (60%+ Retention Structure)** from `references/viral-script-prompt.md`:
   - ① **黄金钩子 / 悬念追问** (0–10s must hook with a counterintuitive, visceral question)
   - ② **打破常识 / 现状铺垫与反转** (state common belief, then shatter it in one line)
   - ③ **拉出内幕 / 矛盾激化与转折** (reveal a little-known detail or anomaly)
   - ④ **真相揭秘 / 底层逻辑与终极答案** (deliver the business/human-nature truth)
   - ⑤ **引发互动 / 认知总结与评论区问题** (elevate the takeaway + leave a debate prompt)
4. **Deliverables from Step 1**:
   - Save the full annotated script (with 5-beat timing breakdown, visual metaphor cues, and **Fact-Check Checklist**) to `<project>/scripts/<topic>.txt`.
   - Save the clean spoken-only script (short, colloquial, first-person sentences, 3.5–5s per beat, no AI-ese) to `<project>/narration.txt`.
   - Cite authoritative sources for all objective facts/data; mark unverified lore as "据民间流传".

### 2. Select Channel Style from `explainer-video`
1. Resolve `$EXPLAINER_ROOT` (`E:\VibeCoding\Antigravity\explainer-video`, or `$HOME/.cache/doorlessai/explainer-video` as fallback).
2. Consult `$EXPLAINER_ROOT/styles/INDEX.md` (132 templates across 8 categories) and match the topic to the best channel visual style (e.g., `llm-transformer-3d` for AI/math, `system-arch-iso` for architecture, `infographics-flat-motion` for economics/policy, `branch-hardware-3d` for hardware, `kinetic-stomp-drums` for high-energy Shorts, etc.).
3. Read `$EXPLAINER_ROOT/styles/<style-id>/STYLE.md` and inspect `$EXPLAINER_ROOT/styles/<style-id>/demo/index.html` as the visual quality bar.
4. Also read `E:\VibeCoding\Antigravity\explainer-video\skills\explainer-video\SKILL.md` and its `references/` (`director-playbook.md`, `retention-hooks.md`, `dual-aspect-qa.md`, `audio-tts-guide.md`) before authoring.

### 3. Write Retention-First Narration & Shot Plan
- **0–3.5s Hook**: Open immediately with a visual paradox, stark number, or counterintuitive contrast — never a generic title card.
- **Beat Pacing**: Shift visual focal state or camera framing every **3.5–5.0 seconds**.
- **Voiceover & Captions Timing**: Generate TTS and word-aligned captions first when narration is needed:
  ```bash
  python3 "$EXPLAINER_ROOT/core/audio/tts_align.py" \
    --script-file narration.txt \
    --lang <zh|en> \
    --out-wav out/voice.wav \
    --out-json out/captions.json \
    --out-srt out/captions.srt
  ```

### 4. Author Deterministic Scene HTML
Create the project `index.html` using `explainer-video` runtime modules (`/core/runtime/stage.js`, `motion.js`, `physical-world.js`, `cinema.js`, `cinema-fx.js`, `primitives.js`, `sketch-fx.js`, `shaders.js`, `three-helpers.js`):
- **Physical World Over Dashboards**: Express abstract ideas as lit 3D/spatial physical scenes rather than flat boxes.
- **Pure Function of `t`**: Never use `Math.random()` or `Date.now()`; use `createRng(seed)` and `noise2D(x, y, seed)`.
- **Dual-Aspect Native**: Build with `st.isPortrait` and `st.safe` so both `16:9` and `9:16` render cleanly.
- **Registered Typography & SFX**: Draw text with `st.drawText`, `st.drawParagraph`, `st.drawChip` for `readcheck`, and populate `events: [{ t, sfx, gain }]` with procedural Foley cues. **Never** render numbered chapter/section pill badges (e.g. `01 · ...`, `04 · ...`) above headlines.

### 5. Dual-Aspect QA & 1080p MP4 Render
1. Run mandatory dual-aspect QA before rendering:
   ```bash
   node "$EXPLAINER_ROOT/core/render/readcheck.mjs" <project-html-or-style> --aspect both
   ```
   Fix any clipped/overlapping text or blank frames and re-run (up to 3 passes) until `"passed": true`.
2. **Render BOTH `16:9` and `9:16` `-14 LUFS` mastered 1080p MP4s and posters** (default on every run):
   ```bash
   # 16:9 横屏 (1920x1080)
   node "$EXPLAINER_ROOT/core/build-film.mjs" <project-html-or-style> \
     --aspect 16:9 \
     --fps 30 \
     --out out/<project>-16x9.mp4 \
     --poster out/poster-16x9.webp

   # 9:16 竖屏 (1080x1920)
   node "$EXPLAINER_ROOT/core/build-film.mjs" <project-html-or-style> \
     --aspect 9:16 \
     --fps 30 \
     --out out/<project>-9x16.mp4 \
     --poster out/poster-9x16.webp
   ```
   > **Windows PowerShell Note**: On Windows, `readcheck.mjs` and `build-film.mjs` may exit silently when invoked directly due to `import.meta.url` path comparison, and may require `python3.exe` on `PATH`. Invoke them reliably via `node --input-type=module -e "import { runReadcheck } from './core/render/readcheck.mjs'; ..."` and `import { buildCompleteFilm } from './core/build-film.mjs'; ...` from `$EXPLAINER_ROOT` (with a `python3.exe` shim on `PATH` if only `python.exe` is installed).
3. Extract 2–3 representative PNG frames with `ffmpeg` and inspect them visually before delivering the final MP4 path.

### 6. Generate Multi-Platform Publishing Pack (同步生成多平台发布信息)
Immediately after rendering the final MP4 (or alongside delivery), **always** generate a ready-to-publish metadata pack following `references/platform-publish-guide.md` and save it to `<project>/out/publish-info.md`:
1. **Four Platforms Covered**:
   - **抖音 (Douyin)**: Strictly separate **作品标题 (short title, ≤30 chars)** and **作品描述 (body description, 60–150 chars)**, plus 2-line cover text, 5 SEO/traffic hashtags (`#话题`), and pinned comment prompt.
   - **微信视频号 (WeChat Channels)**: Short titles (6–16 chars), share-worthy body copy tailored for朋友圈/群转发 & 搜一搜, hashtags, and pinned comment.
   - **YouTube (100% English ONLY)**: Strictly **all-English** titles (3 variants: Viral Hook / Search SEO / Shorts), keyword-rich description (above-the-fold hook + summary + hashtags), 15–20 comma-separated search tags, thumbnail text, and English pinned comment. Zero Chinese characters allowed in the YouTube section.
   - **B站 (Bilibili)**: High-CTR titles (3 variants), structured intro with SEO keywords & 三连 CTA, cover text, 6–10 Bilibili tags, and pinned comment.
2. **Viral + Search Optimization**: Every platform's copy must be tailored to its own recommendation algorithm and search behavior (never copy-paste the same text across platforms).

### 7. Update & Sync Workflow (更新与 GitHub 同步)
When the user asks to **update** the `animation-channel` skill/engine or **sync** plugin changes to GitHub:
1. **Update Upstream Engine (`explainer-video`)**:
   ```powershell
   powershell -ExecutionPolicy Bypass -File "C:\Users\huang\.gemini\config\plugins\animation-channel\scripts\sync.ps1" -UpdateEngine
   ```
   This pulls the latest templates and runtime from `doorlessai/explainer-video` (`git pull --rebase --autostash origin main`) and runs `npm install` if dependencies changed, while preserving local MCP Studio customizations.
2. **Sync Plugin & Studio Code to GitHub**:
   Whenever `SKILL.md`, `rules/AGENTS.md`, `studio/studio-app.html`, `mcp_config.json`, or `scripts/` are modified, commit and push immediately:
   ```powershell
   powershell -ExecutionPolicy Bypass -File "C:\Users\huang\.gemini\config\plugins\animation-channel\scripts\sync.ps1" -Message "<concise commit message>"
   ```
   - If `origin` is not yet configured on `C:\Users\huang\.gemini\config\plugins\animation-channel`, ask the user for their new GitHub repository URL and run `git -C "C:\Users\huang\.gemini\config\plugins\animation-channel" remote add origin <url>` before pushing.
