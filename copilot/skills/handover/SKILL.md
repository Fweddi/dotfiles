---
name: "handover"
description: "Write or read session handover notes in the private Fweddi/handovers repo cloned at ~/handovers, so work survives dev container rebuilds and fresh sessions. Use when the user asks for a handover, to save where we are, to wrap up the session, or to pick up from the last handover."
---

# Handover

Handover notes live in the private `Fweddi/handovers` repository, cloned to `~/handovers`, so they outlive the container. Run `handover-sync` first to clone or update it. If that fails, say so once and offer to write the note to `plans/` in the current repository instead.

## Writing a handover

Keep one file per repository and session in `~/handovers/<repo-name>/`, named `YYYY-MM-DD-HHMM-<short-topic>.md`, and rewrite that same file on later updates in the session. Note its name once you have chosen it so you can find it again after compaction. Use these sections and keep each to a few lines:

- **Goal**: what the work is for.
- **State**: what is done, what is half done, and the branch or PR it is on.
- **Decisions**: what was chosen and why, including anything ruled out.
- **Next steps**: the first thing to do when resuming.
- **Pointers**: key files, commands and links, with enough detail to find them again.

Never put secrets, tokens or credentials in a note. After writing, run `git -C ~/handovers add -A`, commit with a short message, and `git -C ~/handovers push`.

## Picking up

Run `handover-sync` and list the newest notes for the current repository in `~/handovers/<repo-name>/`. Several sessions can write to the same repository, so never assume the latest note is the right one: ask which to continue if the user has not said. Read the chosen note, summarise its goal and next steps, and from then on rewrite that same file instead of creating a new one.
