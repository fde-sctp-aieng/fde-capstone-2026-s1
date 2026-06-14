# How To Present Your Solution
## A Guide For Teams

Read this with your whole team at least a week before demo day. Presenting your system is not a formality tacked onto the build. It is the moment your customer decides whether they would trust you with their problem, and it is graded. The single thing that separates a forgettable demo from a convincing one is your ability to stand at a whiteboard and reason about your own solution out loud, including the parts that are hard and the parts that are unfinished.

## Why whiteboarding is the heart of this

In a real forward deployment you spend a surprising amount of time at a whiteboard with the customer, sketching how the system works, why you made a choice, and what happens in the awkward case they just raised. Slides cannot do this. Slides are rehearsed and frozen, and the customer can tell. A whiteboard is live, which means it proves you actually understand your own system rather than having memorised a script about it. When the customer asks "what happens if the data is missing", a team that reaches for the marker and sketches the path is far more convincing than a team that flips to a backup slide. We are asking you to whiteboard precisely because it is harder to fake, and because it is the real skill.

You will use slides or a screen for the live demo of the working system, because the customer needs to see it run. But the explanation of how and why your system works should happen at the board, in your own hand, in real time.

## The shape of your twenty-five minutes

You have roughly twenty-five minutes. A structure that works is to spend the first few minutes framing the problem as you understood it, then move to the board to walk through your solution, then run the live demo, then take the customer's questions. Keep the framing short. The customer knows their own problem better than you do, so your job in the opening is to show that you understood the deeper need underneath their stated request, not to recite the brief back to them.

The board walkthrough is the centre of gravity. Spend real time here. The demo proves the system runs, but the whiteboard proves you understand it, and understanding is what earns trust.

## What to draw on the board

Your whiteboard explanation should build up in layers as you talk, not appear all at once. Start with the customer's problem on the left and the outcome they want on the right, then fill in how your system gets from one to the other.

Draw the flow of data through your system, from the messy input the customer actually has to the output they can act on. Show where the AI model sits, where your own logic sits, and where a human stays in the loop. Customers care enormously about where the human is, because that is where their trust lives, so make that boundary explicit on the board.

Draw your decision logic for the case that matters most in your scenario. For most of these projects there is one hard judgement the system has to get right, such as when to escalate, when to flag, or when to admit uncertainty. Sketch that decision as a branching path so the customer can see exactly how your system decides, and where it hands off to a person.

Then, and this is the part weak teams skip, draw the hard case. Pick the nastiest input in your scenario, the buried emergency or the contradictory record or the missing field, and trace it through the diagram you just drew. Show the customer the path that input takes and where your system catches it. If you can do this convincingly, you have shown that you built for reality and not just for the clean demo.

## How to whiteboard well

Narrate as you draw. Silence while you write loses the room. Say what each box is as you put it down, and why it is there. The customer should be able to follow the logic from your voice even if they look away from the board.

Build, do not reveal. Draw the diagram live, layer by layer, rather than uncovering a pre-drawn masterpiece. The point of the board is that it is happening now. A pre-drawn diagram is just a slide on a wall.

Keep it legible and sparse. A whiteboard with forty tiny boxes is unreadable and signals a team hiding behind complexity. Five clear boxes and the arrows between them say more. If your real system is complex, draw the simple version and tell the customer you are simplifying, which is itself a sign of understanding.

Leave room to respond. Do not fill the whole board in your prepared walkthrough. The most important drawing you do will be in response to the customer's questions, when they ask "what about this case" and you step back to the board to sketch the answer. Keep space for that, because that unrehearsed sketch is where you win or lose them.

## Sharing the work across the team

Decide your roles before demo day and rehearse them. A common split is to have one person frame the problem and run the live demo, one person lead the whiteboard explanation, and the others handle specific areas of questioning where they did the deepest work. Everyone should speak, because a team where one person carries the whole presentation looks like a team where one person did the whole project, and the GitHub history will be checked against that impression.

When a question comes, the person who built that part should answer it, even if someone else has been leading. Customers notice when the right expert steps forward, and it signals a real team rather than a single carrier with passengers.

## Handling the customer's hard questions

Your customer, played by the instructor, will push you. They will ask for the edge case, not the happy path. They will ask what happens when the system is wrong. They will voice a skeptical stakeholder. This is the point of the exercise, so do not treat tough questions as attacks. Treat them as the customer doing their job.

When you are asked a hard question, the strongest move is almost always to go to the board and draw the answer. If they ask what happens when a field is missing, sketch that input entering your pipeline and trace where it gets caught. Reasoning visibly through a question you did not rehearse is far more convincing than a smooth verbal answer, because it shows the understanding is real.

When you do not know, say so plainly and reason toward what you would do. "We did not handle that case, but here is how we would, and here is why we think it is rare" is a strong answer. Bluffing is a weak one, and your customer will catch it. Honesty about limitations is a feature in this exercise, not a confession. The teams that name their own limits clearly tend to score higher than the teams that pretend to have none, because naming limits is exactly what a trustworthy engineer does.

Resist the urge to retreat into technical detail when the customer asks a customer question. If they ask whether the system saves them time, answer that, and do not bury them in your embedding model. The board helps here too, because it keeps you anchored to the flow from their problem to their outcome rather than to the internals.

## What the customer is really grading

Underneath every question, the customer is asking one thing: would I trust this enough to stake my work on it. Everything you present should serve that question. A clever architecture that the customer does not trust is worth less than a simpler one they would actually deploy. So aim your whole presentation, and especially your whiteboarding, at earning that trust. Show them the flow, show them where the human stays, show them the hard case being caught, and be honest about the edges. That is what forward deployed engineering looks like, and it is what we are assessing.

## A simple checklist before you walk in

Make sure your live demo actually runs, and bring a recorded backup in case the room fights you, while remembering the live run is what counts. Decide who draws what and who answers what, and rehearse the board walkthrough out loud at least twice, because whiteboarding feels easy until you try to do it while talking. Pick your hard case in advance and practise tracing it through your diagram. Leave space on the board for the questions you cannot predict. And agree as a team that when you are pushed, your instinct is to pick up the marker rather than reach for a slide.
