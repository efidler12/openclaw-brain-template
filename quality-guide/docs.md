# Docs Quality Guide

For: help docs, README files, onboarding guides, API documentation, internal explainers.

## Rules

1. **Lead with what the user wants to do.** Not "what this is" — "how to do X". Reference docs and tutorials are different; pick one per page.
2. **Show, don't just tell.** Every concept gets at least one concrete example. Code blocks, screenshots, sample payloads.
3. **Test every command and code snippet you write.** Untested commands in docs are a betrayal — user pastes, breaks, loses trust.
4. **No "obvious" omissions.** Install steps, prerequisites, env vars, version requirements. Assume the reader has nothing set up.
5. **Match the product's actual current state.** If a feature is in_progress, don't write docs as if it works. Write what works today; flag what's coming.
6. **Skim-friendly.** Headings, lists, short paragraphs. A wall of prose loses readers in 5 seconds.
7. **One outcome per page.** Don't chain "and also here's how to X, Y, Z". Split into separate docs.
8. **No marketing in docs.** Save the pitch for the landing page. Docs are utility.

## Checklist

- [ ] Page leads with a user goal, not a definition?
- [ ] Every concept has at least one concrete example?
- [ ] Every command/code snippet was actually run and works?
- [ ] Prerequisites and install steps included?
- [ ] Reflects current product state (no docs for unbuilt features)?
- [ ] Skim-friendly (headings, lists, short paragraphs)?
- [ ] One outcome per page?
- [ ] No marketing language ("powerful", "seamless", "industry-leading")?
- [ ] Edge cases / common errors addressed?

## Example

**Bad:** "Alice.In's powerful Project Brain seamlessly orchestrates your workflow. To get started, simply configure your environment."
**Why:** Marketing language, vague action ("configure your environment"), no concrete steps.

**Better:**
```
## Connect your project

1. Run `alice init` in your project root.
2. Paste your API key when prompted (get one at alice.in/keys).
3. Confirm by running `alice status` — you should see "connected".

If `alice status` shows "no key", run `alice init` again and check for typos.
```
