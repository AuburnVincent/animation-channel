# Animation Channel Plugin Rules

- Use `E:\VibeCoding\Antigravity\explainer-video` as the primary `EXPLAINER_ROOT` for the `explainer-video` engine (falling back to `$HOME/.cache/doorlessai/explainer-video` only if unavailable).
- Follow deterministic rendering rules in all generated scenes: never call `Math.random()` or `Date.now()`; use `createRng(seed)` and `noise2D(x, y, seed)` from `core/runtime/motion.js`.
- Always register on-screen text via `st.drawText(...)`, `st.drawParagraph(...)`, and `st.drawChip(...)`, and run `node <EXPLAINER_ROOT>/core/render/readcheck.mjs <project> --aspect both` until `"passed": true` before rendering final MP4s.
- **No Chapter/Section Pill Badges**: Do NOT render numbered chapter/section pill badges or category tags (e.g., `01 · 残酷真相`, `04 · 顶级善良`) above headlines on video frames. Keep on-screen text clean with only the core headline/subtext and captions.
- **Dual-Aspect Rendering by Default**: Always render BOTH `16:9` (`out/<project>-16x9.mp4`) and `9:16` (`out/<project>-9x16.mp4`) MP4s on every video generation run, unless the user explicitly requests a single aspect ratio.
- Keep all new animation project files in `E:\VibeCoding\Antigravity\explainer-video\<项目名>\`, without modifying engine source directories (`core/`, `styles/`, `skills/`, `docs/`).
