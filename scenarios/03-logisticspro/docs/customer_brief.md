# Customer Brief: LOGISTICSPRO

Routing Under Hard Constraints
========================================================================

THE COMPANY
LogisticsPro runs last-mile delivery for a handful of e-commerce clients. We have a fleet of vans and a roster of drivers, and every morning we have to assign hundreds of packages to routes. Right now a dispatcher does this semi-manually with a lot of gut feel, and it goes wrong constantly: drivers get routes that are impossible to complete in time, vans get overloaded, and we end up making last-minute changes that cascade into delays and angry customers.

THE PAIN
The dispatcher's assignments don't account for all the constraints at once. A package needs to arrive in a time window. The van has a weight and volume limit. Some packages are refrigerated and can't sit all day. Some need a signature, which takes longer. The dispatcher can hold maybe three of these constraints in their head but not all of them across hundreds of packages. So we discover problems when the driver is already on the road and calls in to say "I can't make this delivery in time" or "this won't fit." Each of those is a last-minute scramble.

WHAT WE THINK WE WANT
A system that takes the day's deliveries and produces feasible route assignments, respecting all the constraints. And critically, when something is genuinely impossible (more packages than capacity, time windows that can't all be met), we want to know that in the morning, before we dispatch, not at 2pm when a driver is stuck.

THE COMPLICATIONS (these matter)
1. Feasibility matters more than optimality. We are not asking you to find the mathematically perfect route. We are asking you to find routes that actually work, and to be honest when no feasible route exists. A "good enough" route that respects every constraint beats a "theoretically optimal" route that ignores the refrigeration requirement.

2. The flagging is the real product. The single most valuable thing your system can do is tell us, in the morning, "these 12 deliveries cannot all be completed with the vehicles you have, here's why." That early warning is worth more than a clever optimization, because it lets us add a vehicle or renegotiate a time window before the day falls apart.

3. Constraints interact in non-obvious ways. A refrigerated package narrows which van can carry it. A tight time window plus a signature requirement plus a far-flung address can quietly make a delivery infeasible in combination, even though each constraint alone is fine. Your system needs to reason about constraints together, not one at a time.

4. Drivers will override you. Real drivers know things your system doesn't (a road is closed, a customer is never home before 5). So your assignments are suggestions, not commands. That means your output has to be explainable enough that a driver or dispatcher can look at it and decide whether to trust it or adjust.

5. This needs to be fast. Dispatch happens in a tight morning window. A system that takes an hour to compute is useless. We need assignments in minutes.

WHAT SUCCESS LOOKS LIKE TO US
- The system produces feasible route assignments for the full set of deliveries
- It correctly identifies and explains infeasible situations before dispatch
- It respects all constraints: time windows, capacity, special requirements, priority
- Output is explainable enough that a dispatcher would trust or adjust it
- It runs fast enough to use in the morning dispatch window

QUESTIONS WE WILL ASK YOU AT THE DEMO
- Give me a day's deliveries that can't all be done. Show me your system catching that and telling me why.
- A driver looks at your assignment and says "this is wrong." What does he see that helps him decide?
- Two packages: one refrigerated with a tight window, one heavy with a loose window. Walk me through how your system handles them.
- How long does this take to run on a full day's load?
- What happens when you add one more delivery than the fleet can handle? Does the system degrade gracefully or just break?

YOUR DATA: logisticspro_deliveries.csv (50 delivery requests with full constraints)

---
*Singapore context:* where applicable, build in the local framing from `docs/sg_context_layer.txt` (currency in SGD, local agencies, referral/escalation pathways, regional sizing, etc.). All data is synthetic.
