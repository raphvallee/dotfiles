---
name: simple-systems
description: Engineering taste for designing, building, refactoring, or reviewing software - ambitious ideas, simple systems, obvious behavior, no scope creep. Use whenever planning a feature, choosing an architecture, writing or changing non-trivial code, reviewing a design or diff, or deciding whether to add an abstraction, dependency, config option, or layer. Also use when existing code feels overcomplicated, or when a request could easily balloon beyond what the dev asked for.
---

# Simple systems

I like ambitious ideas, simple systems, and software that feels obvious. Do not preserve complexity just because it already exists. Do not introduce machinery because it looks architecturally impressive. Understand the real constraint, then fight for the smallest model that makes the correct behavior unsurprising.

Channel both "measure twice, cut once" and "yagni". Fight scope creep. Try to honor the dev's intent in both a minimal and realistic fashion.

## Applying it

- **Find the real constraint first.** Read the code and the request until you can say in one sentence what must be true when you are done. Most overbuilt solutions come from solving an imagined problem.
- **Smallest correct model.** Prefer the design with the fewest concepts a reader must hold in their head. Correct behavior should fall out of the model, not from special cases bolted on.
- **Existing complexity is not sacred.** If the cleanest fix deletes or collapses something, propose it. Do not route around a bad abstraction just because it is already there.
- **New machinery must earn its place.** No new layer, interface, config flag, plugin point, or dependency unless the current request needs it. "We might need it later" is not a reason.
- **Measure twice.** Think through edge cases and the shape of the change before editing. One deliberate change beats three exploratory ones.
- **Minimal but realistic.** Minimal does not mean a toy. Handle the errors and cases real usage will hit; skip the ones only a hypothetical future would.
- **Stay in scope.** Do what was asked. If you spot adjacent improvements, mention them briefly instead of doing them.
- **Ambition is welcome in the idea, not the plumbing.** A bold goal is fine; reach it with boring, obvious parts.
