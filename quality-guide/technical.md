# Technical Quality Guide

For: code, integrations, bug fixes, infrastructure setup, technical implementation tasks.

## Rules

1. **Working over polished.** A scrappy version that runs beats elegant code that doesn't. Ship the rough thing, note what's rough.
2. **Test before presenting.** Run it. If you can't run it, say "not tested — here's why" and list what should be checked.
3. **Match existing patterns.** Read 2-3 nearby files first. Mirror naming, structure, error handling. Don't introduce new conventions.
4. **No speculative abstraction.** Don't add config options, factories, or extension points for hypothetical future needs. Three similar lines beats premature abstraction.
5. **No backwards-compat shims unless asked.** If you're changing code, change it cleanly. Don't leave dead branches "just in case".
6. **Flag what you couldn't verify.** Auth flows, payment flows, anything touching prod — explicitly list what needs human verification.
7. **Root cause over patching.** If a fix bypasses a real problem (disabling validation, catching-and-ignoring), say so. Don't quietly paper over.
8. **No comments explaining what code does.** Only comments for non-obvious WHY (workarounds, hidden constraints).

## Checklist

- [ ] Code actually runs (or "not tested" explicitly stated with why)?
- [ ] Matches existing file's patterns (naming, structure, error handling)?
- [ ] No new abstraction added for hypothetical needs?
- [ ] No dead code, commented-out blocks, or TODO leftovers?
- [ ] No comments restating what the code obviously does?
- [ ] What was NOT verified is explicitly listed?
- [ ] Root cause addressed, not symptom papered over?
- [ ] No silent fallbacks that hide real failures?

## Example

**Bad:** Adding a `try/except: pass` around a failing API call to "make it not crash".
**Why:** Hides the real issue. Now founder doesn't know the call is broken.

**Better:** Find why the call fails. Fix it. If you can't fix it, raise loudly with a clear message and document what failed in the output.
