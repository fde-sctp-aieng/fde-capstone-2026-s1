# Customer Brief: RETAILFLOW

Reducing Returns by Getting Fit Right
========================================================================

THE COMPANY
RetailFlow is an online fashion retailer. Our return rate is 35%, and the overwhelming majority of returns are fit problems: too tight, too loose, ran small, didn't suit the customer's body. Every return costs us shipping both ways, restocking, and often the item can't be resold. Returns are quietly eating our margin alive, and the customer who returns something is also a customer who's frustrated and less likely to buy again.

THE PAIN
Customers can't try clothes on before buying online. They guess their size, they guess how it'll fit their body, and they guess wrong 35% of the time. Our sizing charts help a little but most people don't read them, and even when they do, a size chart doesn't tell you whether a slim-fit jean will work for muscular thighs or whether a maxi dress will drown a petite frame.

WHAT WE THINK WE WANT
An AI that helps customers find the right item and size before they buy, by understanding their body type and fit preferences and steering them toward things that will actually work, and away from things that won't. We want the return rate down from 35% to 20%.

THE COMPLICATIONS (these matter)
1. Fit is subjective and personal. One person's "fitted" is another's "too tight." Some people like oversized, some hate it. Your system can't just match measurements to a size chart; it has to understand preference, which means it has to ask the right questions without being annoying or invasive.

2. You can't see the customer. You don't have their photo or body scan. You have to infer body type and fit needs from a short, comfortable conversation. Ask too much and they bail. Ask too little and your recommendation is a guess. Finding that balance is the core design problem.

3. Steering customers AWAY from purchases is part of the job. This feels counterintuitive for a retailer, but telling a customer "honestly, this one tends to run small and might not work for you, try this instead" builds trust and prevents a return. A system that just upsells everything will not move the return rate. The willingness to say "not that one" is the feature.

4. The product data is full of hidden signals. Our catalog notes that one item "runs small, size up," that another has a 40% complaint rate about thigh tightness, that a third is beloved across all body types. A good system mines these signals. A naive one ignores them and recommends the high-return item to the wrong person.

5. You'll measure success on personas, not real customers. You won't have live shoppers in three weeks. So you need to define representative customer personas (body types, preferences, concerns) and demonstrate that your recommendations would prevent the bad fits that drive returns.

WHAT SUCCESS LOOKS LIKE TO US
- The system recommends correct sizes and suitable products for different body types
- It steers customers away from items likely to be returned for them
- It mines the fit signals in our product data (runs small, complaint patterns, body-type matches)
- The conversation is short and comfortable, not an interrogation
- You can show, via personas, that this would plausibly cut returns

QUESTIONS WE WILL ASK YOU AT THE DEMO
- Show me your system telling a customer NOT to buy something. Why is that good for us?
- A customer with muscular thighs wants slim-fit jeans. What does your system do?
- How few questions can you ask and still give a good recommendation?
- How do you know your recommendations actually reduce returns and aren't just plausible?
- One of our merchandisers worries this will suppress sales. What do you tell her?

YOUR DATA: retailflow_catalog.txt (products with sizing, fit, complaint, and body-type data)

---
*Singapore context:* where applicable, build in the local framing from `docs/sg_context_layer.txt` (currency in SGD, local agencies, referral/escalation pathways, regional sizing, etc.). All data is synthetic.
