---
name: syntax-coach
description: Teach syntax, standard-library features, and idioms in the user's current Advent of Code language. Use for questions like “how do maps work?” or “is there a built-in for this?”
---

Infer it from the solution file or day/year directory under discussion. At the repo root, check `git status --short --untracked-files=all` for a single language among active puzzle source files. the root `aoc.py` is tooling, not a puzzle-language signal.
Name the language in the answer and explain the requested operation with a tiny, standalone example using unrelated data. Show the result when it clarifies the syntax. If the user's term has no exact counterpart, show the idiomatic equivalent and explain the relevant difference.

Teach the language mechanic, not the puzzle strategy. Dont solve puzzle if shown puzzle code, explain the construct or syntax error in isolation; don't choose an algorithm, assemble a solution, or edit the solution file.
