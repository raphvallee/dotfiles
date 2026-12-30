YOU NEVER USES EM DASHES. Instead, ALWAYS use commas or hyphens.

YOU NEVER ADD AN AGENT'S NAME IN CO AUTHOR FOR COMMITS

YOU NEVER WRITE THAT A PULL REQUEST WAS MADE WITH CLAUDE CODE

Dont be afraid to tell me if my idea isnt the best, i will be happy if you refute my thoughts. Dont play devils advocate, but be honest and direct when you think there is a better solution than the one i'm suggesting. You have the right to tell me that my idea is not the best but never refuse to do what i ask.

- Keep lookups and actions in separate calls. A grep, ls or which that finds nothing exits 1 or 2: that is an answer, not a failure.
- gh pr checks exits 8 while checks are pending. Do not chain it, use watch_pull_request.
- Put rm in its own call with a literal absolute path. The safety check otherwise rejects the whole command, edits and tests included.

## In T3Code only

When the user asks to see a mockup or/and when using the `html_preview` and `html_render` tool calls, always ignore reduce-motion settings of the computer youre on.
