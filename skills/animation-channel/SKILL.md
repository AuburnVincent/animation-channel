---
name: animation-channel
description: >-
  End-to-end animation channel producer powered by the explainer-video engine.
  Use when the user provides a topic, pasted content/script, or URL/link and wants to produce a 1080p animated explainer video or Short (16:9 or 9:16) with matched channel visual style, narration, captions, Foley SFX, QA, and MP4 rendering.
---

# Animation Channel Producer (`animation-channel`)

Turn any **topic**, **pasted content/script**, or **URL/link** into a broadcast-grade **1080p MP4 animation** using the local `explainer-video` engine (`E:\VibeCoding\Antigravity\explainer-video`).

## Workflow

### 1. Ingest & Structure Input
Accept any of three input modes:
- **URL / Link**: Fetch and extract the core thesis, key facts, numbers, and narrative arc (using web fetch / reading tools or `search_web` if needed).
- **Topic / Idea**: Research or structure a crisp 4–6 act explanatory arc with a concrete hook, visual metaphors, and a memorable takeaway.
- **Pasted Content / Script**: Preserve the user's core message while tightening it for spoken pacing and visual beats.

Confirm or infer:
- **Aspect Ratio**: `16:9` (1920×1080, default for YouTube/Bilibili explainers) or `9:16` (1080×1920, for Shorts/Reels/Douyin).
- **Language**: Match the user's language (`zh` or `en`) for narration, on-screen typography, and captions.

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
- **Registered Typography & SFX**: Draw text with `st.drawText`, `st.drawParagraph`, `st.drawChip` for `readcheck`, and populate `events: [{ t, sfx, gain }]` with procedural Foley cues.

### 5. Dual-Aspect QA & 1080p MP4 Render
1. Run mandatory dual-aspect QA before rendering:
   ```bash
   node "$EXPLAINER_ROOT/core/render/readcheck.mjs" <project-html-or-style> --aspect both
   ```
   Fix any clipped/overlapping text or blank frames and re-run (up to 3 passes) until `"passed": true`.
2. Render the final `-14 LUFS` mastered 1080p MP4 and poster:
   ```bash
   node "$EXPLAINER_ROOT/core/build-film.mjs" <project-html-or-style> \
     --aspect <16:9|9:16> \
     --fps 30 \
     --out out/explainer.mp4 \
     --poster out/poster.webp
   ```
3. Extract 2–3 representative PNG frames with `ffmpeg` and inspect them visually before delivering the final MP4 path.

### 6. Update & Sync Workflow (更新与 GitHub 同步)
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
