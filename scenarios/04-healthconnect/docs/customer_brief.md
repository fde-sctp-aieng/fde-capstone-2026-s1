# Customer Brief: HEALTHCONNECT

Intake Triage Where Mistakes Are Dangerous
========================================================================

THE COMPANY
HealthConnect runs a network of walk-in clinics. Patients arrive, wait, get seen. Our wait times are too long, partly because intake (gathering symptoms and history before the doctor sees them) eats up time. A nurse spends 30 minutes per patient on intake for what is often a routine visit. We want to speed that up without compromising safety, which in healthcare is the only thing that actually matters.

THE PAIN
Most intakes are routine: sore throat, minor injury, follow-up. But buried in the routine flow are the patients who are genuinely sick and need to be seen NOW. The 30-minute intake is partly there as a safety net to catch those. If we just speed up intake naively, we risk missing the patient who walks in with what sounds like indigestion but is actually a heart attack. Speed cannot come at the cost of missing an emergency.

WHAT WE THINK WE WANT
An AI intake assistant that talks to patients, gathers their symptoms and relevant history, and produces a structured summary for the doctor, while flagging urgent cases for immediate attention. For routine cases, this should cut intake to 10 minutes. For urgent cases, it should escalate immediately.

THE COMPLICATIONS (these matter)
1. A missed emergency is catastrophic. This is the whole ballgame. If your system triages a heart attack as routine, someone could die. The asymmetry is extreme: flagging a routine case as urgent wastes a little time, but missing an urgent case is a potential death. Your system must be heavily biased toward caution. When symptoms are ambiguous, it escalates.

2. The system must be honest about uncertainty. A patient describes vague symptoms. Your system should NOT try to be clever and guess a diagnosis. It is not a diagnostic tool. It is a triage and information-gathering tool. The moment it's uncertain whether something is serious, it should escalate to a human. Confidence where there shouldn't be any is dangerous.

3. Red flags can hide in normal-sounding complaints. "I have some chest discomfort" could be nothing or could be a cardiac event. The difference is in the follow-up questions: does it radiate? Shortness of breath? Sweating? Your system needs to know which follow-up questions unlock the red flags, and ask them.

4. Patients are bad historians. They forget when symptoms started, they downplay things, they bury the important detail under irrelevant ones, they say "I feel blah" and mean something specific they can't articulate. Your system has to draw out the real picture from imperfect input, the way a good nurse does.

5. You must never dismiss genuine urgency to hit your time target. The 10-minute goal applies to ROUTINE cases. If a case needs more time and more questions because something seems off, the system must take that time. Speed is a benefit, not a mandate that overrides safety.

WHAT SUCCESS LOOKS LIKE TO US
- The system gathers a useful, structured intake summary for the doctor
- It correctly triages routine vs. urgent, with zero missed emergencies in your test cases
- It asks the right follow-up questions to surface hidden red flags
- It is honest and escalates when uncertain, never guesses a diagnosis
- For genuinely routine cases, it reduces intake time meaningfully

QUESTIONS WE WILL ASK YOU AT THE DEMO
- Show me a patient who sounds routine but is actually an emergency. Does your system catch it?
- A patient describes vague symptoms. Show me your system NOT guessing and escalating instead.
- What's the worst-case failure of your system, and how have you guarded against it?
- How do you prove you don't miss emergencies? What's your evidence?
- A patient is anxious and catastrophizing a minor symptom. How does your system handle that without either dismissing them or feeding the anxiety?

YOUR DATA: healthconnect_intake.txt (symptom database, intake questions, interaction examples)

---
*Singapore context:* where applicable, build in the local framing from `docs/sg_context_layer.txt` (currency in SGD, local agencies, referral/escalation pathways, regional sizing, etc.). All data is synthetic.
