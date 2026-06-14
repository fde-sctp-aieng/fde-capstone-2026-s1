# Customer Brief: INSUREFLOW

Claims Intelligence for a Mid-Size Insurer
========================================================================

THE COMPANY
InsureFlow is a regional property and casualty insurer handling about 4,000 auto and liability claims per month across three states. We are not a tech company. Our claims team is 60 adjusters, most of whom have been doing this for 10+ years and are skeptical of anything that smells like it might replace their judgment.

THE PAIN
Every claim that comes in is a pile of documents: police reports, medical records, repair estimates, witness statements, correspondence. A senior adjuster spends roughly three hours reading through each complex claim before they can even begin to make decisions. They are extracting the same things every time: how severe is the injury, who is liable, what is our exposure, and are there any red flags that change the picture. Three hours times 4,000 claims is a bottleneck that delays payouts, frustrates customers, and burns out our best people on work that feels mechanical.

WHAT WE THINK WE WANT
Something that reads a claim and pulls out the key facts so an adjuster can review in 45 minutes instead of three hours. We want injury severity, liability assessment, coverage exposure, and any risk flags surfaced automatically. We do not want it making decisions. We want it doing the reading so the human can do the judging.

THE COMPLICATIONS (these matter)
1. Accuracy is not optional. If your system says "minor injury" on a claim that's actually a traumatic brain injury, and an adjuster trusts that and lowballs the reserve, we have a legal and financial disaster. We would genuinely rather the system say "I'm not sure, a human needs to look at this" than confidently get it wrong. A confident wrong answer is worse than no answer.

2. Our adjusters do not trust black boxes. If your system flags a claim as high-severity, the adjuster needs to see WHY. "The system said so" will get your tool thrown in the trash on day one. Every extraction and every flag needs to point back to the specific language in the document that supports it.

3. The documents are messy. Medical reports use jargon and abbreviations. Police reports contradict witness statements. Some claims have a pre-existing condition that muddies whether the current injury is even related to the accident. Your system has to handle ambiguity, not just clean cases.

4. There are edge cases that are exactly where the money is. A claim with a delayed symptom presentation (pain showing up two weeks later) might be legitimate or might be fraud. A claim where our policy limit is clearly going to be exceeded needs to be escalated to coverage counsel immediately, not buried in a pile. These edge cases are rare but they are the ones where getting it right matters most. Your system catching these is worth more to us than perfect performance on routine claims.

5. We cannot give you real customer data. Everything you get is anonymized. In production, you'd integrate with our claims management system, but for now you work with samples.

WHAT SUCCESS LOOKS LIKE TO US
- An adjuster can review a complex claim in 45 minutes instead of three hours
- The system correctly classifies injury severity at least 95% of the time
- Every output points to its evidence in the source documents
- The system flags the dangerous edge cases (policy limit exposure, fraud indicators, pre-existing condition complications) reliably
- When the system is uncertain, it says so rather than guessing
- An adjuster who is skeptical of AI would, after seeing it work, actually use it

QUESTIONS WE WILL ASK YOU AT THE DEMO
- Show me a claim where your system was uncertain. What did it do?
- One of our adjusters thinks this will replace her job. What do you tell her?
- A medical report says "patient reports pain but examination shows no objective findings." How does your system handle that?
- If your system is 95% accurate, what happens with the 5%? How would we catch those in practice?
- Walk me through the most dangerous claim in the dataset and show me your system catching it.

YOUR DATA: insureflow_claims.txt (15 anonymized claims)

---
*Singapore context:* where applicable, build in the local framing from `docs/sg_context_layer.txt` (currency in SGD, local agencies, referral/escalation pathways, regional sizing, etc.). All data is synthetic.
