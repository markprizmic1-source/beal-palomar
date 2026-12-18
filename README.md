# Beal's conjecture in Lean — port of OpenAI's formalization

This repository contains a Lean 4 / Mathlib proof of Beal's conjecture in its gcd form:

> If `A, B, C ≥ 1` and `x, y, z > 2` are natural numbers with `A^x + B^y = C^z`, then `gcd(A, B, C) > 1`.

- **Challenge (statement):** `ComparatorChallenges/Beal.lean`, `BealConjecture.beal_conjecture`. The statement is copied from Google DeepMind's [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/9ffa7bd5a460631db90ce965bf3121f3d66d31fb/FormalConjectures/Wikipedia/BealConjecture.lean).
- **Solution (proof):** `OAI/NumberTheory/Beal/GCD.lean`.
- **Comparator config:** `comparator.json`. The proof uses only the axioms `propext`, `Classical.choice` and `Quot.sound`.

## Provenance and authorship

The formalization was produced by an internal OpenAI AI system and published at [openai/math](https://github.com/openai/math) (commit `d8a83e95f2784780115951f4e26343f0de305676`, directory `lean/`) under the Apache-2.0 licence. **The substantive work is OpenAI's.** OpenAI's companion manuscript, *Beal's conjecture and primes of order three* (December 14, 2026), is unrefereed. OpenAI states that the Lean proof uses a different argument from the paper. Andrew Sutherland reported a mechanical verification of the original formalization: <https://math.mit.edu/~drew/beal/>.

Mark Prizmic is listed as author and responsible maintainer only as the human responsible for this ported version. He did not write the original proof. The port was carried out with AI assistance (Anthropic's Claude), and the submitter reports that OpenAI approved this registration.

## What the port changes

Palomar requires Lean ≥ v4.35.0-rc2 and Lean's module system. The port:

1. Copies the 924-file import closure of the theorem from `openai/math` unchanged. This is the first commit, so the copy can be audited on its own.
2. Moves from Lean v4.34.1 / Mathlib `d13f23b7` to Lean v4.35.0 / Mathlib `56a00585`.
3. Adds `module` headers to the 7 files that lacked them.
4. Repairs 15 places broken by Mathlib changes: renamed or relocated lemmas, imports that the module system now requires explicitly, and the new `IsMulFG`-based definition of `Submonoid.FG`.

No statement or mathematical argument was changed. See the commit history for the exact diff.

## Licence

Apache-2.0, as for the original. See `LICENSE`. File headers retain the original copyright notices.
