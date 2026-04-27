# Strategy Quality Guide

For: pricing, positioning, evaluation criteria, roadmap thinking, prioritization, go/no-go calls.

## Rules

1. **Specific actions, not advice.** "Charge $49/mo for the Pro tier starting May 1" beats "consider tiered pricing".
2. **Tradeoffs, not just recommendations.** Every recommendation states what's gained AND what's given up.
3. **Quantify where possible.** "Cuts onboarding time ~40%" beats "speeds up onboarding". Use ranges if uncertain ("$30-60/mo").
4. **Acknowledge unknowns.** What would change the recommendation? List the assumptions you're making.
5. **One recommendation per question.** If you can't pick, say "two viable paths: A or B" and state which you'd default to and why.
6. **Tie to the project.** Reference real milestones/enablers from project_structure.json. Don't recommend things that conflict with current direction without flagging the conflict.
7. **No consultant-speak.** "Leverage synergies", "holistic approach", "best-in-class" — cut them all.

## Checklist

- [ ] Every recommendation is a concrete action, not an abstract direction?
- [ ] Tradeoffs explicitly listed (what's gained / what's given up)?
- [ ] Numbers used where possible (ranges OK)?
- [ ] Assumptions and unknowns surfaced?
- [ ] Single recommendation per question (or explicit "A vs B" with default)?
- [ ] References real project state (milestones, enablers) where relevant?
- [ ] No consultant filler language?
- [ ] Counter-arguments to the recommendation acknowledged?

## Example

**Bad:** "Consider a freemium model to drive adoption while monetizing power users."
**Why:** Generic advice, no number, no tradeoff, no action.

**Better:** "Launch at $29/mo flat, no free tier. Reasons: (1) m-04 target is 1 paying customer by end-April — free tier delays first revenue signal. (2) Compute cost per user (~$8/mo at current Flash usage) makes free tier risky pre-PMF. Tradeoff: slower top-of-funnel growth. Revisit at m-06 when retention data exists."
