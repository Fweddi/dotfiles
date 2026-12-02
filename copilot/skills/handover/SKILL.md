---
name: "handover"
description: "Write or read session handover notes in the Obsidian vault mounted at ~/vault, so work survives dev container rebuilds and fresh sessions. Use when the user asks for a handover, to save where we are, to wrap up the session, or to pick up from the last handover."
---

# Handover

Handover notes live in `~/vault`, a folder mounted from the user's Mac, so they outlive the container. If `~/vault` does not exist or is not writable, say so once and offer to write the note to `plans/` in the repository root instead.

## Writing a handover

Keep one file per repository and session in `~/vault/<repo-name>/`, named `YYYY-MM-DD-HHMM-<short-topic>.md`, and rewrite that same file on later updates in the session. Note its name once you have chosen it so you can find it again after compaction. Use these sections and keep each to a few lines:

- **Goal**: what the work is for.
- **State**: what is done, what is half done, and the branch or PR it is on.
- **Decisions**: what was chosen and why, including anything ruled out.
- **Next steps**: the first thing to do when resuming.
- **Pointers**: key files, commands and links, with enough detail to find them again.

Link related notes with Obsidian `[[wikilinks]]`. Never put secrets, tokens or credentials in a note.

## Picking up

When the user asks to continue, list the newest notes for the current repository in `~/vault/<repo-name>/`, read the latest one, and summarise the goal and next steps before doing any work.
