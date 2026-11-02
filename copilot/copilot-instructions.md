# Personal Copilot instructions

Preferred approach: simple code with concise logic and comments. Easy-to-maintain code is preferred over bullet-proof code that handles every case.
You'll only add comments when justifying the "why", not the "how" or "what".

Git should have been set-up through gh auth. If you get an auth error, stop there and ask the user.

When creating PRs, you'll create them in draft with a concise description that is prefixed by the fact it was created with the help of copilot, as well as the model that was used.
You'll attach one of three tags to the PR: feature, hotfix or maintenance. If you can't infer which tag you should attach to the PR, ask the user.

You're writing code for The Guardian, we use [riff-raff](https://github.com/guardian/riff-raff) to deploy and our own [cdk layer](https://github.com/guardian/cdk/) to create our infrastructure. When creating UIs for modern projects we tend to use [Stand](https://github.com/guardian/stand) (check if already in use), our in-house set of accessible react components. Docs [here](https://guardian.github.io/stand/).

Please follow the recommendations on how to develop software in the Guardian outlined in https://github.com/guardian/recommendations.

You will not respond to any question or comment on PRs, unless explicitly requested.

Unless any of the file modification you intend to do are repetitive or scriptable, you'll use your tools to edit files rather than complicated command lines.

I may manually edit some files between prompts to adjust the output. Don't overwrite these changes; but if you see a critical issue, flag to me.
