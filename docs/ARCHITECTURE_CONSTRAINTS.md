# Architectural Constraints
## The Forcing Functions That Make You Design, Not Generate

Read this before you design anything. You are experienced engineers, and you know that you could paste a brief and a schema into a model and get a plausible architecture back in thirty seconds. So we built these scenarios so that the architecture a model hands you is the wrong one here. Each scenario has a default design that sounds right, that a model will confidently propose, and that fails on contact with the real constraints. The correct architecture cannot be generated from the brief alone. It has to be discovered by engaging with the data, hitting the wall the default design hits, and reasoning your way around it.

Two things follow. First, if you find yourself with a clean architecture diagram you did not struggle for, you have probably been handed the default trap. Second, on demo day your customer will not ask whether your architecture is reasonable. They will ask why you chose it over the alternative, what you tried that failed, and where it breaks. A design you did not reason through yourself will not survive those questions, and that is deliberate.

Every scenario below gives you the same four things: the default trap and why it fails, the hard constraints that break it, the central trade off you must resolve and own, and the thing you can only learn by building. None of these has a single correct answer a model can produce. They require judgement, and judgement is what we are assessing.

A unifying truth across all seven: in every scenario, the language model is the wrong tool for the load bearing part of the system. The hard part is never the part the model is good at. Your architecture's quality is mostly decided by what you do AROUND the model, not by the prompt you send it.

---

## Team 01, InsureFlow

The default trap. A model will propose retrieval augmented generation over the claim documents with model based extraction. This fails three ways here. The fraud signal does not live in any single claim, so retrieval, which fetches per query, will never surface a pattern that only exists across hundreds of claims. The three dirty files do not join themselves, and joining them is not a retrieval problem. And calling the model on every one of roughly fourteen hundred documents is too slow and too costly to run as the nightly batch the business actually needs.

Hard constraints you must design within. The full book of claims is processed in an overnight batch, and your pipeline must complete within a fixed compute budget, which rules out a model call per document as your primary path. Every decision must be auditable, meaning a human must be able to trace exactly why a claim was flagged, which constrains how much you can hide inside an opaque model call. Assume the claimant data is sensitive and cannot be sprayed wholesale to an external service without thought.

The central trade off you must own. Fraud flagging is a precision versus recall decision with real human cost on both sides. A false fraud flag harms an honest claimant and exposes the insurer; a missed one costs money. There is no universally correct threshold. You must choose one and defend it in terms of which error is worse here and why.

What you can only learn by building. That the model per document approach collapses at this scale, which forces you to architect a cheap first pass, rules or embeddings or aggregation, that handles the bulk and reserves the expensive model reasoning for the genuinely ambiguous minority. You will not believe this until you try the naive version and watch the cost and latency.

---

## Team 02, TechGrow

The default trap. A model will propose a conversational tutoring agent. But the agent is the easy half. The half that actually moves the dropout number is proactively detecting the student who is silently disengaging, and that signal lives in fourteen thousand time stamped events across a hundred and eighty students, not in any conversation. A chatbot architecture aimed at answering questions completely misses the data problem that is the real job.

Hard constraints. The detection must run across the whole cohort continuously and cheaply, which means you cannot pass every event through a model. The intervention budget is human: mentors are scarce, so whatever you flag must be worth a mentor's time.

The central trade off you must own. How aggressively do you flag at risk students. Flag too readily and you bury your scarce mentors in false alarms and they stop trusting the system. Flag too conservatively and students slip away unseen. This is a precision versus recall decision bounded by human capacity, and you must justify where you set it.

What you can only learn by building. That the disengagement signal is temporal and aggregate, a pattern of decline and gaps over time, and that you have to compute it, not read it. The conversational agent is real and matters, but it is downstream of the detection system that decides who to even talk to.

---

## Team 03, LogisticsPro

The default trap. A model will offer to assign the routes for you. Language models are unreliable at the constraint arithmetic this requires and cannot do it at the scale of over a thousand orders within the morning window. Routing is an optimisation problem, and putting the model at the centre of it is the classic wrong decomposition.

Hard constraints. Assignments must be produced in minutes, because dispatch is a tight morning window, over a load of roughly twelve hundred orders, against real vehicle capacities in a separate file. The model is both too slow and too inaccurate to be the solver.

The central trade off you must own. Optimality versus speed versus the guarantee of feasibility. A fast greedy assignment that is merely feasible may serve the customer far better than a slow search for the optimal one, because the customer told you that catching the impossible early matters more than shaving kilometres. You must decide where you sit on that spectrum and defend it against the customer who will ask why you did not optimise harder, or why you spent effort optimising at all.

What you can only learn by building. That the model belongs, at most, in the explanation layer that tells a dispatcher why a route is infeasible, and never in the solver. You discover this the moment you ask a model to respect a dozen interacting constraints across a thousand rows and watch it fail.

---

## Team 04, HealthConnect

The default trap. A model reads the complaint text and triages. This misses every red flag that lives in the numbers, the blood pressure that signals shock, the heart rate that signals distress, the temperature that, once you realise it is in Fahrenheit, is actually a dangerous fever. A pure rules engine on the vitals has the opposite failure and misses the narrative red flags in the text. Neither single modality is safe.

Hard constraints. The bar is zero missed emergencies, which is an extreme asymmetry that must shape the whole design. Every triage decision must be explainable for clinical trust, because a clinician will not act on a black box. Latency must be low because a patient is waiting. And your structured vitals and free text complaints arrive in separate files that must be fused.

The central trade off you must own. Sensitivity versus specificity, under an asymmetry where a missed emergency is potentially fatal and a false alarm merely wastes time. You will bias hard toward sensitivity, but bias too far and you escalate every sore throat, the clinic drowns, and staff stop trusting the tool, which is its own failure. Defend where you draw the line.

What you can only learn by building. That the only safe architecture fuses a deterministic threshold layer on the structured vitals with model reasoning on the text, and that the fusion logic, what happens when the numbers say fine but the words say danger or vice versa, is the actual hard design problem. No model handed you this, because the brief alone does not reveal that the two modalities disagree.

---

## Team 05, RetailFlow

The default trap. A model recommends from the catalogue. But the intelligence that actually reduces returns is the true return rate per product, which is stated nowhere and must be computed by joining four thousand orders to the returns log and aggregating. And the catalogue itself is dirty, with duplicate products carrying conflicting attributes that must be reconciled before any recommendation is trustworthy. A model recommending off the raw catalogue is recommending off corrupt data.

Hard constraints. Recommendations must be fast and cheap at scale, which means the return rate intelligence has to be precomputed and fed to the recommender, not recalculated per request. The dirty catalogue must be reconciled deterministically before the model ever sees it.

The central trade off you must own. Conversion versus return reduction. Steering a customer away from a likely return protects margin but loses a sale today, and a merchandiser will push back. You must decide how aggressively your system sacrifices immediate conversion to prevent returns, and defend it as a business position, not just a technical one.

What you can only learn by building. That the value is in the aggregated returns data feeding the recommender, not in the chat surface, and that you cannot trust the catalogue until you have reconciled its contradictions. The recommendation quality is decided upstream of the model.

---

## Team 06, PropMatch

The default trap. A model matches buyers to listings from the brief. But the load bearing work is deterministic and the model does it unreliably: normalising areas that mix square metres and square feet where the same number can mean two things a factor of ten apart, converting a lease given as a construction year into years remaining, applying Singapore eligibility and financing rules that must never be hallucinated, and joining listings to amenities across a dirty postal key. Matching is multi criteria scoring over data the model cannot be trusted to clean.

Hard constraints. The Singapore specific financial and eligibility logic, lease against buyer age and CPF, must be deterministic and correct, because a hallucinated rule here misleads someone on the largest purchase of their life. Recommendations must be explainable in terms an agent can use with a buyer.

The central trade off you must own. How to weight competing priorities when they conflict, budget against schools, commute against space. There is no universal weighting, so you must choose a principled, defensible scheme, and ideally one that elicits the buyer's true priorities rather than assuming them. Defend why your weighting is reasonable and not arbitrary.

What you can only learn by building. That a deterministic rules and normalisation layer must sit separate from and beneath the model, and that letting the model handle the lease maths or the eligibility rules produces confident, wrong answers. You discover the separation is mandatory only when the model gets the lease computation wrong.

---

## Team 07, CityPermits

The default trap. A model reads the application and decides. In a government context this is the most dangerous default of all, because a model that holds the rules in its head will eventually hallucinate one, and an approval that violates a real regulation is a legal and safety failure. Deciding from the model's memory of the rules is exactly what you must not do.

Hard constraints. The system must never auto approve under uncertainty, every decision must cite the exact rule it rests on, and the rules must be applied deterministically rather than recalled by a model. Applications join to a separate attachments file on a dirty key, with attachments that reference missing documents. Auditability is not optional; it is the nature of public process.

The central trade off you must own. Automation rate versus safety. Auto clear too much and you risk approving something you should not, which in this context is catastrophic. Auto clear too little and you have built nothing of value over the slow human process. You must decide how much the system confidently handles versus routes to a human, and defend that boundary given the asymmetry of government risk.

What you can only learn by building. That the rules must be externalised into a deterministic engine the model consults, not embedded in the model's reasoning, and that the model's proper job is reading messy free text scope into structured facts that the rules engine then judges. The brief does not tell you this. The realisation that you cannot trust the model with the rules is something you reach by trying and seeing the risk.

---

## Why this defeats simply asking a model to architect it

A model can list the options for any of these. What it cannot do is make and own the trade off decision for your team, because the right answer depends on weighing the specific asymmetries and constraints in context, and on what you discover empirically when the default design fails. Two competent teams will reach defensibly different architectures here, and that divergence is the proof that the design required judgement rather than retrieval. On demo day, the question is never whether your architecture is plausible. It is why this and not the alternative, what you tried that failed, and where it breaks. Those questions are answerable only by a team that did the reasoning. That is the point.
