# Customer Brief: TECHGROW ACADEMY

Keeping Students from Quitting
========================================================================

THE COMPANY
TechGrow is an online coding bootcamp. We take people with no programming background and try to make them job-ready in 16 weeks. We charge $12,000 per student. About 30% of them drop out before finishing, and most of those drop out in the first four weeks when the material gets hard and they start feeling stupid. Every dropout is a person who lost money and confidence, and a refund or reputation hit for us.

THE PAIN
Students get stuck and then they disappear. By the time a human mentor notices someone hasn't submitted work in a week, that student has usually already mentally quit. The struggle is invisible until it's too late. Our mentors are good but they're stretched across 40 students each and they're reactive, not proactive. We need to catch struggling students early and intervene before they spiral into "I'm not cut out for this."

WHAT WE THINK WE WANT
An AI tutor that proactively reaches out to students who seem to be struggling, diagnoses what kind of trouble they're in (Is it a syntax error they can't see? A logic bug? A fundamental misunderstanding of the concept?), and either helps them through it or, when it's beyond what a bot should handle, escalates to a human mentor with context.

THE COMPLICATIONS (these matter)
1. Bad tutoring is worse than no tutoring. A struggling student who gets a confusing or condescending response from your bot is more likely to quit, not less. The emotional stakes are real. These are adults who already feel out of their depth. If your bot makes them feel dumber, you've actively hurt them.

2. Students can smell BS instantly. If your bot pretends to know something it doesn't, or gives a generic non-answer, students lose trust immediately and stop engaging. Honesty is a feature. A bot that says "I'm not totally sure about this one, let me get a mentor" is more trustworthy than one that bluffs.

3. Diagnosing the RIGHT problem is the hard part. A student says "my code doesn't work." The actual problem could be a typo, a logic error, a misunderstanding of how loops work, or a conceptual gap about what programming even is. Each requires a totally different response. Misdiagnosing means your help doesn't land, and the student feels more lost.

4. Knowing when to escalate is critical. Some students need a human. Someone who is conceptually lost on objects and classes, or who is showing signs of giving up emotionally, needs a mentor, not more bot messages. If your system keeps a struggling student trapped in a bot loop when they need a human, you've failed them. But if it escalates everything, you've added no value. The judgment of when to hand off is the core challenge.

5. You can't actually measure dropout in three weeks. We're asking you to reduce a 30% dropout rate to 20%, but you won't have a real cohort to test on. So you need to define a proxy: how do you demonstrate that your tutoring would plausibly help retention? What does "good tutoring" even look like, measurably?

WHAT SUCCESS LOOKS LIKE TO US
- The system correctly identifies what kind of problem a student has (syntax, logic, conceptual, emotional)
- The help it gives actually addresses that specific problem
- The system is honest when it doesn't know, and escalates gracefully
- A struggling student interacting with it would feel helped, not patronized
- You can articulate a believable theory of why this reduces dropout, with a way to measure it

QUESTIONS WE WILL ASK YOU AT THE DEMO
- Show me your bot helping a student who is about to give up. Now show me one where it should have escalated and did.
- A student asks a question your bot can't answer well. Show me what happens.
- How do you know your bot is helping and not just generating plausible-sounding text?
- One of our mentors says "this bot is going to give students bad habits." How do you respond?
- What's your evidence this would actually move the dropout number?

YOUR DATA: techgrow_interactions.txt (knowledge base + student interaction logs)

---
*Singapore context:* where applicable, build in the local framing from `docs/sg_context_layer.txt` (currency in SGD, local agencies, referral/escalation pathways, regional sizing, etc.). All data is synthetic.
