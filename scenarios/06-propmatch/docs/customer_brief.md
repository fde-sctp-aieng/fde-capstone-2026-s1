# Customer Brief: PROPMATCH

Matching Buyers to Homes Under Trade-offs
========================================================================

THE COMPANY
PropMatch is a real estate brokerage. Our agents spend hours sifting through listings to find properties that match each buyer. It's slow, and worse, agents often show buyers homes that look right on paper (right price, right bedrooms) but are wrong in ways that matter (terrible commute, bad schools, a lifestyle mismatch). Buyers get frustrated, agents waste showings, and deals take longer.

THE PAIN
Matching a buyer to a home is not a filtering problem, even though everyone treats it like one. Two buyers with identical budgets and bedroom needs can want completely different homes because one is a young professional who wants walkability and the other is a family that wants good schools and a yard. The trade-offs are the whole game: budget versus schools, commute versus space, move-in-ready versus character. Our agents juggle these intuitively but it takes them two hours per client and they still miss things.

WHAT WE THINK WE WANT
A system that takes a buyer's preferences and priorities and recommends properties that genuinely fit, ranked, with an explanation of why each one matches. We want to cut agent search time from two hours to twenty minutes and, more importantly, have the recommendations actually land so buyers say "yes, these are right."

THE COMPLICATIONS (these matter)
1. This is about trade-offs, not filters. Any system can filter by price and bedrooms. The value is in understanding that THIS buyer will trade a longer commute for better schools, while THAT buyer won't. Your system has to weigh competing priorities, not just check boxes. A recommendation engine that just filters is worthless to us; we already have that.

2. Buyers don't know what they want until they see it. A buyer says they want a big yard, then falls in love with a downtown condo. Stated preferences are a starting point, not the truth. Your system should help surface the real priorities, possibly by asking good questions, and shouldn't take every stated preference as gospel.

3. The explanation is half the product. An agent needs to walk into a showing and tell the buyer why this home fits them. "The system recommended it" is useless. "This one's a bit over budget but it's in the top-rated school district you said was your priority, and the commute is still under 30 minutes" is gold. Your reasoning has to be legible and persuasive.

4. Hidden factors drive satisfaction. A home's appeal depends on things not in the basic listing: maintenance burden of an older house, HOA fees that eat the budget advantage, salt-air upkeep on a beach house, a "cheap" home in a weak school district. Your system should reason about these hidden costs and trade-offs, not just the headline numbers.

5. You'll evaluate on buyer personas. With no live buyers, you'll demonstrate against representative buyer profiles (the young professional, the growing family, the retiree, the first-timer, the commuter). For each, do your top recommendations actually fit, and can you explain why convincingly?

WHAT SUCCESS LOOKS LIKE TO US
- The system recommends genuinely fitting properties for different buyer profiles
- It reasons about trade-offs, not just filters on criteria
- It explains each recommendation in terms an agent could use with a buyer
- It accounts for hidden factors (maintenance, HOA, school/price trade-offs)
- An agent using it would save time AND show better-matched homes

QUESTIONS WE WILL ASK YOU AT THE DEMO
- Two buyers, same budget and bedrooms, different lives. Show me your system recommending different homes and explaining why.
- A buyer says they want a yard but your system thinks they'd love a condo. What does it do?
- Show me a recommendation that's over budget but still right. Justify it the way an agent would to a buyer.
- How does your system handle the cheap house in the bad school district? Does it understand why that's a trap for a family?
- What makes this better than the filter on any real estate website?

YOUR DATA: propmatch_properties.txt (6 properties with full detail, 5 buyer profiles)

---
*Singapore context:* where applicable, build in the local framing from `docs/sg_context_layer.txt` (currency in SGD, local agencies, referral/escalation pathways, regional sizing, etc.). All data is synthetic.
