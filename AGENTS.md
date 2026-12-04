# VV Studios editor handbook

The standalone handbook goes to editors before they get dashboard access. Edit copy in `index.html` and print/screen layout in `handbook.css`.

The user is likely non-technical and on Windows. Communicate in plain English without git, branch, or CSS jargon.

## Update the handbook

1. **Check required tools first.** Before starting, check that `git` (for syncing and saving online) and Chrome or Edge (for PDF export) are installed. If any required tool is missing, ask the user for permission to install it for them.
2. **Sync dashboard reference (only when updating dashboard UI or workflows).** Skip this for copy, rate, or link edits. If the target release is unclear, ask the user in plain English whether the changes are already live (`production`) or an upcoming release (`dev`). Run `.\scripts\sync-ref.ps1` on Windows (`./scripts/sync-ref.sh` on macOS/Linux), passing `dev` for an upcoming release. Use `.ref/vvstudios` for reference only.
3. **Check the target branch.** Inspect `src/sites/studio/features/editor`, `src/sites/studio/features/sessions`, `src/sites/studio/features/handbook`, `GLOSSARY.md`, and `src/domain/revisions/rules.ts` when those files exist on the target branch.
4. **Update pages and UI previews.** Edit affected pages in `index.html` and `handbook.css`. Keep onboarding, editing specs, pay, and all four deliverable reference links unless the request changes them. When pages are added or removed, update the contents page and page numbers.
   - **UI previews:** Build dashboard UI previews directly inline in `index.html` and `handbook.css` using the reference components and styles (`src/styles.css`, `src/sites/studio/styles.css`) with sample data instead of saving PNG screenshots (no headless capture, live app, login, or env vars needed). Keep each preview tightly cropped and readable, keep teaching cues outside the interface, and update a preview whenever its UI changes.
5. **Export and verify the PDF.** Run `.\scripts\export-pdf.ps1` on Windows (`./scripts/export-pdf.sh` on macOS/Linux). If headless Chrome/Edge is unavailable, tell the user to open `index.html` in their browser and use Print → Save as PDF. Keep `VV-Studios-Editor-Handbook.pdf` gitignored (generated locally, not synced to GitHub). Verify that it has one 960 × 540 pt page per HTML section, check affected pages for legible UI previews, clipped text, and unwanted page breaks, and verify contents links, bookmarks, contact links, and deliverable references. If the user asks for the PDF at any point, export it if missing or outdated and show them the exact file path where to find it.
6. **Review and sync online.** Summarize what changed in plain English, show the user where to open `VV-Studios-Editor-Handbook.pdf` to review, and ask if they want the updated handbook synced online to GitHub (commit and push). If GitHub isn't set up yet (not signed in or no remote), walk them through setting it up in plain English — either installing and signing in with GitHub CLI (`gh auth login`) or using GitHub Desktop — asking permission before installing anything.

## Design and copy

- Read Anthropic's [frontend-design skill](.agents/skills/frontend-design/SKILL.md) before changing the layout.
- Give each page one clear title. Make prices, deadlines, and actions easy to spot, and set instructions and supporting details at quieter levels.
- Use sentence case everywhere, keeping official names, acronyms, and exact dashboard labels as written in the product. Readers skim: use short directions and keep a label only when it helps the reader act or find a control. Cut eyebrows, repeated titles, and filler.
- Keep the original cover composition (yellow edge, offset mark, and cover subtitle), the Vertigo Visuals masthead, clickable contact footer on every page, linked contents page, and widescreen dark-and-yellow studio style.
- Use cards for distinct tasks or specs, break dense instructions into short steps or bullets, and add a page when a workflow needs room. Align adjacent rows to the same column edges and gaps, and review spacing, type, and visual hierarchy.
- Keep the handbook editable as plain HTML and CSS with working PDF links.
