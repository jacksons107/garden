#lang pollen

~h1{Correspondence Between Tactics and Structural Editing}

It seems like tactics used in theorem provers are similar to structural edits.
Are they the exact same thing, or are there subtle differences?

I also wonder how important tactics have been for LLMs ability to use theorem provers (specifically Lean) effectively.
If they are important, does that imply we should design general purpose languages to provide similar systems for editing,
like structural editing? It seems like part of what makes tactics useful for theorem proving is that you can
break the theorem up into sub-goals that can be indepedently verified and thus parallelized. Are application programs
also divisible in this way?

Can tactics actually be used for application programming? It seems like application programs could be too specific
for tactics. Rather, maybe the issue is that the function implementation needs to be completely derivable from the
function type. If it's not, then I don't think tactics alone could complete the function implementation.
It seems like dependent types allow more of the implementation to be dervied, but I'm not sure if you could ever
completely capture domain-specific business logic in the type alone.
Could you provide specific tactis such that bigger problems must be broken up in a modular way?
Could tactics be a way of enforcing good design?


Are there also connections to macros with these two concepts (tactics and structure editing)?
It seems like part of Lean's usability might come
from the fact that you can write tactics using the same language (Lean) using metaprogramming, vs other
theorem provers where you need a separate language for writing tactics.

Does anything interesting happen when you use tactis with a Unison-style codebase? It kind of feels like it would
be a natural way to work with that type of codebase.
