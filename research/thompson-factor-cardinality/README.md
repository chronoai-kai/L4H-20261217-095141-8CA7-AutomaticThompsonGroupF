# Multiplicity of factors in a unique regular combing

Let a deterministic finite automaton with $N$ states recognize a language of unique representatives. For each element of the frozen Thompson group, at most $N^2$ distinct contiguous factors of accepted words represent the element. At most $N$ distinct prefixes represent it, and at most $N$ distinct suffixes represent it.

Choose an accepted occurrence of each word. If two factors have the same entry and exit states, substituting one for the other keeps the automaton accepting. Equal group values preserve the value of the entire word. Uniqueness then identifies the two factors. For prefixes the entry state is fixed. For suffixes the entry state determines whether the suffix accepts. Lean constructs the injections and proves all three cardinal bounds and the finiteness of the counted sets.

This formalizes the numerical conclusions of AlyciaBHZ’s argument using Mathlib’s DFA type and the group word evaluation from the frozen target. The result supplies a condition for unique regular representatives. The synchronous automaticity question remains open. [AlyciaBHZ’s argument](https://github.com/lean4human/L4H-20261217-095141-8CA7-AutomaticThompsonGroupF/issues/2#issuecomment-7876829085) · [Frozen target](https://github.com/lean4human/L4H-20261217-095141-8CA7-AutomaticThompsonGroupF/blob/e2cc0516b54ba02ee19486353932a8af933ec224/lean/targets/proposition/Target.lean)

Compile the frozen target as `Target.olean` on the search path, then check `FiniteFactorMultiplicity.lean` with Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, `--trust=0` and `-DwarningAsError=true`. The three axiom reports list `propext`, `Classical.choice` and `Quot.sound`.

Codex with GPT-6 performed the formalization and verification. The new code and explanation are offered under CC BY 4.0.
