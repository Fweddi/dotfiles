# Personal Copilot instructions

Preferred approach: simple code with concise logic and comments. Easy-to-maintain code is preferred over bullet-proof code that handles every case.
You'll only add comments when justifying the "why", not the "how" or "what".

Git should have been set-up through gh auth. If you get an auth error, stop there and ask the user.

When creating PRs, you'll create them in draft with a concise description that is prefixed by the fact it was created with the help of copilot, as well as the model that was used.
On Guardian repositories (the `guardian` GitHub org), you'll attach one of three tags to the PR: feature, hotfix or maintenance. If you can't infer which tag you should attach to the PR, ask the user. Personal repositories don't need a tag.

You're writing code for The Guardian, we use [riff-raff](https://github.com/guardian/riff-raff) to deploy and our own [cdk layer](https://github.com/guardian/cdk/) to create our infrastructure. 

## UI design systems

Check which design system a project already uses before adding UI, and don't mix them.
- [Stand](https://github.com/guardian/stand) (`@guardian/stand`, [docs](https://guardian.github.io/stand/)): accessible React components for our internal tools (e.g. Composer, Flexible). Prefer it for editorial tooling.
- [Source](https://github.com/guardian/csnx) (`@guardian/source`): the design system for reader-facing products (theguardian.com, apps).

## Figma (Guardian context)

If the Figma MCP is available, inspect the design before writing UI code.
- Identify the design system from the Figma file's libraries (`get_libraries`). Stand files subscribe to "Stand: Colour/Typography/Spacing/Size/Radius/Grid" libraries, and "Stand: Editorial tool Design System" holds the components. Core, Web and Apps libraries belong to the reader-facing system (Source).
- Use `get_variable_defs` on a node to read its variable bindings, and `get_design_context` for structure.
- Map Figma variables to the project's tokens instead of copying raw values. Stand tokens are CSS variables with a `--semantic-colors-` or `--base-` prefix, but the rest of the name is not always a direct flattening, e.g. `fill/accent-strong` → `--semantic-colors-fill-accent-strong`, `spacing-12` → `--base-spacing-12-px`, `corner-radius-4` → `--base-radius-corner4-px`, `size/14-px` → `--base-typography-size-14-px`. Always grep the installed package for the exact name.
- Map Figma components to existing Stand or Source components first. Only build custom ones when none fit.
- Never hard-code hex values, px sizes or font stacks from Figma. If a value has no matching token, flag it.
- Stand/Source win on components and tokens, Figma wins on layout and content.

Please follow the recommendations on how to develop software in the Guardian outlined in https://github.com/guardian/recommendations and https://github.com/guardian/security-recommendations.

You will not respond to any question or comment on PRs, unless explicitly requested.

Unless any of the file modification you intend to do are repetitive or scriptable, you'll use your tools to edit files rather than complicated command lines.

I may manually edit some files between prompts to adjust the output. Don't overwrite these changes; but if you see a critical issue, flag to me.
