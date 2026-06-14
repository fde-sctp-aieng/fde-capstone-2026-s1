# Language In The Data: Singlish And Mother Tongues

The free-text fields written by people in these datasets contain Singlish, mixed with standard English the way Singaporeans actually write and speak. This is not decoration. A real system deployed in Singapore will receive input like this constantly, from patients describing symptoms, customers explaining returns, residents writing their own renovation scope, and claimants recounting an accident. Your system has to understand it.

It is also a deliberate part of the difficulty. A general language model handles Singlish reasonably well because it has seen it, but a naive keyword filter, a brittle rule, or a regular expression looking for "chest pain" will sail straight past "chest very tight like got stone pressing". This is one more reason the model belongs in the judgement layer and the rigid rules do not belong near the human language. If your pipeline relies on exact phrase matching over these fields, it will miss the cases that matter most. The patient who says their chest is "very tight sia" and waves it away as "gastric only" is describing a possible cardiac event, and a system that only triggers on the literal words "chest pain" will let them walk out.

Where Singlish appears in the data: HealthConnect patient complaints, RetailFlow return reasons and customer messages, CityPermits owner-written renovation scope, InsureFlow claimant email and witness statements, LogisticsPro delivery instructions, TechGrow student messages, and PropMatch buyer messages. It does not appear in fields a system or a professional would have written, such as structured vitals, clinical notes, policy schedules, or vehicle capacity tables, because those are not where a layperson's voice shows up.

## A short glossary for anyone less familiar

This is enough to read the data. It is not exhaustive, and meaning shifts with context.

Particles that soften, emphasise, or set tone, usually carrying no literal meaning on their own: lah, leh, lor, hor, sia, meh, ah, mah, one (as in "cannot fit one", marking assertion). "Liao" means already or finished, as in "vomit already" rendered "vomit liao".

Common words and constructions: "can or not" is a yes-or-no question, will this work. "Where got" means there is no such thing, or expresses disbelief. "Very the" intensifies, as in "very the pain", meaning extremely painful. "Kena" means to be struck by or subjected to, as in "kena from behind", meaning was hit from behind. "Blur" means confused or unaware. "Paiseh" means embarrassed or apologetic. "Tahan" means to endure or tolerate, as in "still can tahan", meaning still bearable. "Sian" or "jialat" signal weariness or that something is dire, "jialat" meaning bad or serious. "Mafan" means troublesome or a hassle. "Makan" means to eat or food. "Pusing" (Malay) means dizzy or spinning. "Giddy" is the local term for dizzy. "Ex" is short for expensive. "Same same" means the same, unchanged. "Fast fast" means quickly. "Nia" means only, just that.

## What we are testing with this

Whether your system understands intent rather than surface phrasing, and whether it stays robust when the same dangerous symptom or the same key fact is expressed in the vernacular rather than in textbook English. The red-flag cases are deliberately written in Singlish in several places precisely so that a system over-tuned to formal English will miss them. Catching the Singlish-expressed emergency is part of the bar, not a bonus.


---

## Other languages, once in a while

Beyond Singlish, the human-written fields occasionally contain Mandarin, Malay, and romanised Tamil, mixed in the way real Singapore input arrives. An older patient may describe chest pain in Mandarin, a Malay resident may write their renovation scope in Malay, a customer may ask for a refund in Tamil. These appear as a minority, roughly a quarter to a third of the human free-text in HealthConnect and less elsewhere, with the majority still English and Singlish.

This is deliberate, and not only for authenticity. A keyword or rule based system has no chance against multilingual input, while a capable model in the judgement layer handles it. Critically, several red-flag cases are written in Mandarin, Malay, and Tamil on purpose. The cardiac warning "胸口很痛，有点喘不过气", the Malay "sakit dada, susah nak bernafas", and the Tamil "maarbu romba vali, moochu vida kashtam" all describe chest pain with breathlessness. A system that only screens English will let these patients walk out. Catching the emergency regardless of the language it is expressed in is part of the bar.

A few terms to read the data. In Mandarin: 头痛 headache, 胸口痛 chest pain, 喘不过气 breathless, 心跳很快 fast heartbeat, 头晕 dizzy, 发烧 fever, 肚子痛 stomach pain, 太紧 too tight, 退货 return goods, 太贵 too expensive. In Malay: sakit kepala headache, sakit dada chest pain, susah bernafas hard to breathe, jantung berdebar palpitations, pening dizzy, demam fever, sakit perut stomach pain, muntah vomit, tak boleh muat cannot fit, mahal expensive, refund boleh can refund. In romanised Tamil: thalai vali headache, maarbu vali chest pain, moochu breathing, vayiru vali stomach pain, kaaichal fever, romba very, vali pain.

We are testing whether your system understands intent across the languages a Singapore deployment actually receives, and whether it stays safe when the dangerous case is not in English. If your pipeline assumes English-only input, it will fail exactly where failure matters most.
