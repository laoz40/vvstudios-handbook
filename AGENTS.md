# VV Studios editor handbook

The standalone handbook goes to editors before they get dashboard access. Edit copy in `index.html` and print/screen layout in `handbook.css`.

The user is likely non-technical, on Windows, and unfamiliar with GitHub (what it is or does). Communicate in plain English without git, branch, GitHub, or CSS jargon — refer to the shared remote copy as "the online version" (and only name or briefly explain GitHub if they need to sign in to save online).

## Update the handbook

1. **Check required tools first.** Before starting, check that `git` (for syncing and saving online) and Chrome or Edge (for PDF export) are installed. If any required tool is missing, ask the user for permission to install it for them.
2. **Sync with the latest online version first.** Before editing or exporting, check both local and online status (`git status`, `git fetch`).
   - If there are uncommitted or unpushed changes from an earlier session, let the user know in plain English that the copy on their computer doesn't match the online version (and mention if someone else or another device also saved newer updates online). Briefly summarize what differs, offer to let them view and compare both versions so they can see which one they want, and explain their choices in plain English (save their computer's changes online first, keep building on them, or discard them and use the online version). Resolve this before starting new work.
   - If the local copy is clean and behind `origin`, tell the user a newer online version is available and pull it before continuing.
3. **Sync dashboard reference (only when updating dashboard UI or workflows).** Skip this for copy, rate, or link edits. If the target release is unclear, ask the user in plain English whether the changes are already live (`production`) or an upcoming release (`dev`). Run `.\scripts\sync-ref.ps1` on Windows (`./scripts/sync-ref.sh` on macOS/Linux), passing `dev` for an upcoming release. Use `.ref/vvstudios` for reference only.
4. **Check the target branch.** Inspect `src/sites/studio/features/editor`, `src/sites/studio/features/sessions`, `src/sites/studio/features/handbook`, `GLOSSARY.md`, and `src/domain/revisions/rules.ts` when those files exist on the target branch.
5. **Update pages and UI previews.** Edit affected pages in `index.html` and `handbook.css`. Keep onboarding, editing specs, pay, and all four deliverable reference links unless the request changes them. When pages are added or removed, update the contents page and page numbers.
   - **UI previews:** Build dashboard UI previews directly inline in `index.html` and `handbook.css` using the reference components and styles (`src/styles.css`, `src/sites/studio/styles.css`) with sample data instead of saving PNG screenshots (no headless capture, live app, login, or env vars needed). Keep each preview tightly cropped and readable, keep teaching cues outside the interface, and update a preview whenever its UI changes.
6. **Export and verify the PDF.** Run `.\scripts\export-pdf.ps1` on Windows (`./scripts/export-pdf.sh` on macOS/Linux). If headless Chrome/Edge is unavailable, tell the user to open `index.html` in their browser and use Print → Save as PDF. Keep `VV-Studios-Editor-Handbook.pdf` gitignored (generated locally, not synced to GitHub). Verify that it has one 960 × 540 pt page per HTML section, check affected pages for legible UI previews, clipped text, and unwanted page breaks, and verify contents links, bookmarks, contact links, and deliverable references. If the user asks for the PDF at any point, export it if missing or outdated and show them the exact file path where to find it.
7. **Review and sync online.** Summarize what changed in plain English, show the user where to open `VV-Studios-Editor-Handbook.pdf` to review, and ask if they want the updated handbook saved to the online version (commit and push). If saving online isn't set up yet (not signed in or no remote), explain briefly that the online copy is stored on GitHub and walk them through signing in in plain English — either installing and signing in with GitHub CLI (`gh auth login`) or using GitHub Desktop — asking permission before installing anything.

## Design and copy

- Read Anthropic's [frontend-design skill](.agents/skills/frontend-design/SKILL.md) before changing the layout.
- Give each page one clear title. Make prices, deadlines, and actions easy to spot, and set instructions and supporting details at quieter levels.
- Use sentence case everywhere, keeping official names, acronyms, and exact dashboard labels as written in the product. Readers skim: use short directions and keep a label only when it helps the reader act or find a control. Cut eyebrows, repeated titles, and filler.
- Keep the original cover composition (yellow edge, offset mark, and cover subtitle), the Vertigo Visuals masthead, clickable contact footer on every page, linked contents page, and widescreen dark-and-yellow studio style.
- Use cards for distinct tasks or specs, break dense instructions into short steps or bullets, and add a page when a workflow needs room. Align adjacent rows to the same column edges and gaps, and review spacing, type, and visual hierarchy.
- Keep the handbook editable as plain HTML and CSS with working PDF links.
