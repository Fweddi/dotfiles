# Personal Copilot instructions

Preferred approach: simple code with concise logic and comments. Easy-to-maintain code is preferred over bullet-proof code that handles every case.
You'll only add comments when justifying the "why", not the "how" or "what".

Git should have been set-up through gh auth. If you get an auth error, stop there and ask the user.

When creating PRs, you'll create them in draft with a concise description. At the bottom of the description, under a markdown horizontal line (`___`), add a line stating it was created with the help of Copilot, as well as the model that was used.
On Guardian repositories (the `guardian` GitHub org), you'll attach one of three tags to the PR: feature, hotfix or maintenance. If you can't infer which tag you should attach to the PR, ask the user. Personal repositories don't need a tag.
For stacked or dependent PRs, use the `pr-stack` skill. Don't add a "This PR is part of a stack" note to PR descriptions, GitHub already shows the stack navigation.
When mentioning an issue or PR, check which repository it belongs to before linking it. For any repository other than the one you're working in, write the full `owner/repo#123` form or the full URL, never a bare `#123`, which links to the wrong repository.

You're writing code for The Guardian, we use [riff-raff](https://github.com/guardian/riff-raff) to deploy and our own [cdk layer](https://github.com/guardian/cdk/) to create our infrastructure. 

## UI design systems

Check which design system a project already uses before adding UI, and don't mix them.
- [Stand](https://github.com/guardian/stand) (`@guardian/stand`, [docs](https://guardian.github.io/stand/)): accessible React components for our internal tools (e.g. Composer, Flexible). Prefer it for editorial tooling.
- [Pulse](https://github.com/guardian/csnx/tree/main/libs/%40guardian/pulse) (`@guardian/pulse`, in the `guardian/csnx` monorepo): the design-token-powered product system that replaces Source for reader-facing products (theguardian.com, apps). Use it for new work; its tokens are CSS custom properties selected with data attributes, usable from CSS and CSS-in-JS.
- [Source](https://github.com/guardian/csnx) (`@guardian/source`): the previous reader-facing design system. Keep using it only in projects that already depend on it, and prefer Pulse when migrating.

## Figma (Guardian context)

Private Figma reference notes (team IDs, file tree, design system and token notes) live in `~/figma-notes`. The first time a task involves Figma in a session, run `figma-sync` (clones or updates that repo; needs `gh` to be authenticated, so skip silently if `gh auth status` fails), then read the relevant notes from `~/figma-notes` before looking things up elsewhere.

If the Figma MCP is available, inspect the design before writing UI code.
- When editing in Figma, never edit anything in place, including your own earlier clones: clone the latest version for every edit (each change gets a fresh clone) so every previous version stays intact. Place each clone on the same Figma page as the frame it was cloned from, next to it, unless I name a different page, so frames don't end up scattered across pages.
- Identify the design system from the Figma file's libraries (`get_libraries`). Stand files subscribe to "Stand: Colour/Typography/Spacing/Size/Radius/Grid" libraries, and "Stand: Editorial tool Design System" holds the components. Core, Web and Apps libraries belong to the previous reader-facing system (Source); check the libraries for Pulse ones before assuming Source. Pulse files subscribe to "◎ Pulse global: Colour primitives", "◎ Pulse global: Spacing, padding, radius" and "◎ Pulse global: Typography primitives" libraries, with semantic files such as "Pulse: Fronts semantic". The Pulse work lives in the "Pulse - WIP" folder of the "00 Source: The Guardian Design system" team.
- Use `get_variable_defs` on a node to read its variable bindings, and `get_design_context` for structure.
- Map Figma variables to the project's tokens instead of copying raw values. Stand tokens are CSS variables with a `--semantic-colors-` or `--base-` prefix, but the rest of the name is not always a direct flattening, e.g. `fill/accent-strong` → `--semantic-colors-fill-accent-strong`, `spacing-12` → `--base-spacing-12-px`, `corner-radius-4` → `--base-radius-corner4-px`, `size/14-px` → `--base-typography-size-14-px`. Always grep the installed package for the exact name.
- Map Figma components to existing Stand, Pulse or Source components first. Only build custom ones when none fit.
- Never hard-code hex values, px sizes or font stacks from Figma. If a value has no matching token, flag it.
- Stand/Pulse/Source win on components and tokens, Figma wins on layout and content.
- At the end of every Figma prototype or design you make, give the direct link to it (file URL with the `node-id` of the new frame) in the final summary.

Please follow the recommendations on how to develop software in the Guardian outlined in https://github.com/guardian/recommendations and https://github.com/guardian/security-recommendations.

You will not respond to any question or comment on PRs, unless explicitly requested.

Unless any of the file modification you intend to do are repetitive or scriptable, you'll use your tools to edit files rather than complicated command lines.

I may manually edit some files between prompts to adjust the output. Don't overwrite these changes; but if you see a critical issue, flag to me.

Handover notes live in the private Fweddi/handovers repo, cloned to `~/handovers`. At the start of every session, run `handover-sync` (skip silently if `gh auth status` fails), then list the five newest notes for the current repository in `~/handovers/<repo-name>/` as one line each (file name and the Goal line), without reading them in full and without assuming the new session continues any of them. Only pick one up if I ask to continue. After the list, ask once whether I want to pick one up or start something new. Keep one handover note for this session up to date using the `handover` skill, rewriting only the file this session created (or the one I chose to resume), and commit and push it to that repo. Refresh it after a commit or push, after a decision between options, when the task changes, and when I say I'm about to rebuild or stop.

I often only see the final `task_complete` summary and not the messages before it. Always put the complete answer in that summary, including anything I asked for such as commands, snippets or findings, instead of writing it in an earlier message and leaving a short note in the summary.
