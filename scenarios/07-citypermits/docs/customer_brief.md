# Customer Brief: CITYPERMITS

Permit Screening Where Errors Have Legal Weight
========================================================================

THE COMPANY
CityPermits is a municipal building department. We process building permit applications: residential renovations, commercial developments, subdivisions. The process takes 4 to 6 weeks, largely because applications bounce back and forth as we discover missing documents and compliance problems late. We're a government body, which means we're under-resourced, risk-averse, and accountable to the public and to the law.

THE PAIN
Most of the delay is rework. An application comes in, sits in a queue, gets reviewed, and only then do we discover it's missing the electrical drawings, or the contractor's license expired, or the proposed building violates the height limit. We send it back, the applicant fixes it, it goes back in the queue. Each round trip is days or weeks. If we could catch the problems on intake, the whole timeline collapses.

WHAT WE THINK WE WANT
A system that screens applications on arrival: checks for completeness, verifies compliance with the relevant codes, flags issues clearly for the applicant, and routes the application to the right department(s) for review. We want to cut the timeline to 2-3 weeks and reduce the painful back-and-forth.

THE COMPLICATIONS (these matter)
1. We are a government body. Mistakes have legal weight. If your system approves something it shouldn't, or misses a code violation, the consequences aren't just commercial, they're legal and public. An auto-approval that turns out to violate zoning can become a lawsuit or a safety issue. Your system must be conservative to its core: when in doubt, flag for human review. Never auto-approve on uncertainty.

2. Transparency is legally and politically required. Applicants have a right to understand why their application was flagged or rejected. "The algorithm said no" is unacceptable for a government decision. Every flag must cite the specific rule, the specific requirement, and exactly what's missing or wrong. This isn't a nice-to-have; it's a requirement of public process.

3. Different application types have completely different rules. A residential bathroom remodel and a 15-story commercial development are governed by entirely different requirements. Your system has to know which rules apply to which application type and not mix them up. Applying commercial parking rules to a kitchen renovation would be absurd and erode trust.

4. The hard cases are combinations and judgment calls. A subdivision near wetlands needs an environmental study. A commercial building that's both too tall AND short on parking has compounding violations. Some issues are clear-cut (expired license) and some need human judgment (is this environmental assessment "adequate"?). Your system should confidently handle the clear cases and escalate the judgment calls, knowing the difference.

5. Routing is as important as screening. Once issues are identified, the application needs to go to the right people: structural issues to engineering, environmental concerns to environmental services, zoning problems to the planning board. Misrouting wastes the time you're trying to save. The routing logic is part of the deliverable, not an afterthought.

WHAT SUCCESS LOOKS LIKE TO US
- The system correctly identifies missing documents and incomplete applications
- It catches compliance violations (zoning, parking, licensing, environmental)
- It never auto-approves under uncertainty; it flags for human review
- Every flag cites the specific rule and requirement, in plain language
- It routes applications to the correct departments
- An applicant receiving its feedback would understand exactly what to fix

QUESTIONS WE WILL ASK YOU AT THE DEMO
- Show me your system catching a code violation. Now show me it citing the exact rule.
- Give me an application where the right answer is "a human needs to judge this." Does your system escalate?
- A residential and a commercial application come in. Show me your system applying the right rules to each.
- An applicant is angry their permit was flagged. Your system's explanation is what they'll read. Show it to me.
- What's the failure mode that scares you most, and how have you guarded against it?

YOUR DATA: citypermits_applications.txt (sample applications, compliance rules, routing logic)

---
*Singapore context:* where applicable, build in the local framing from `docs/sg_context_layer.txt` (currency in SGD, local agencies, referral/escalation pathways, regional sizing, etc.). All data is synthetic.
