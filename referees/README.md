# The referee reports

All five reports were written by Claude (Anthropic) on 18 December 2026, each in a separate session
that had not written the argument under review. They are the work of an AI model checking the work
of the same AI model, and they do not replace a reading by a human expert.

| File | What it reviews | Outcome |
|---|---|---|
| [short_bound_A.md](short_bound_A.md) | the first note on the short bound | step correct; it supplies the missing induction for the constant |
| [short_bound_B.md](short_bound_B.md), Parts 1 and 2 | the same note, independently | step correct; a second proof of the constant |
| [star_bound_A.md](star_bound_A.md) | the first version of the star bound | accepted, with two sentences to add |
| [star_bound_B.md](star_bound_B.md) | the same version, independently | correct; rewritten with better constants |
| [star_bound_C.md](star_bound_C.md) | the rewritten text in this repository, all sections | accepted; two passages to expand |

Part 3 of `short_bound_B.md` is the first version of the star bound itself: the second referee of
the short bound found it. The star reports A and B review that version. The text in
[PROOF_STARS.md](../PROOF_STARS.md) is the later rewrite by the author of `star_bound_B.md`, and
report C covers it. Section 6 and the better constants were new in the rewrite, so only report C
covers them. After report C, the proof of Theorem 3 in Section 6 was expanded and the comparison at
the end of the table in Section 7 was added, both as the report asks, together with small wording
changes.

In the files, "the note" is the short text in which the step of the short bound was first written
down. It is superseded by [PROOF_SHORT.md](../PROOF_SHORT.md) and not included. "Theorem A" is the
star bound. The percentages are the sessions' own estimates. The only edits are the removal of
local file paths and of references to internal notes.
