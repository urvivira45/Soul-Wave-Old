# Soul Wave: every message, why it exists, and what sets it off

One row per message. Edit the **Copy** column, or write "change to:" next to it.
Nothing here is final.

---

## A. EMAILS, automatic

| # | Email | What sets it off | Why it exists | Status |
|---|---|---|---|---|
| E1 | Order confirmed | Order becomes **Processing** (they paid) | Proof it worked, invoice attached, and the first ask for the unboxing video, which is your only protection on a damage claim | live |
| E2 | On its way | You set the order to **Dispatched** | Tracking link, and the second unboxing reminder, which is the one they actually act on because the box is about to arrive | live |
| E3 | It reached you | You set the order to **Completed**, which is when you confirm delivery | The onboarding email. Tutorials before they start, support hours, the weekly check-in promise, **and the ₹100 or ₹150 coupon** | needs rewrite, still talks about packing |
| E4 | Thank you, and a review | **2 days after E3**, automatic | Asks how it went and asks for the Google review. Separate from E3 so there has been time to actually start | live, needs merging down |
| E5 | Your ₹100 is still waiting | **Day 75** of the 90 | Last nudge before it expires, with the 3 newest kits and an add-to-cart button on each | live, needs the product block |
| E6 | Refunded | You refund in WooCommerce | Double payment, wrong item, bad address. Rare, but silence while money moves is the worst case | live, stock wording |
| E7 | Sign in code | They ask for one | Six digits, ten minutes. Replaces passwords entirely | live |
| E8 | Welcome to the Club | They join from the popup | Joining and hearing nothing is a bad first impression for a list you intend to write to | live |

## B. EMAILS, abandoned cart

| # | Email | What sets it off | Why it exists | Status |
|---|---|---|---|---|
| A1 | Your evening could look a little different | 1 hour after they leave | Sells the evening, not the discount | live |
| A2 | You won't be doing this alone | 24 hours | Names the "I'm not crafty enough" fear | live |
| A3 | Is this for me? (Yes, it is) | 72 hours | Age and gender doubts. Signed by Urvi | live |
| M1 | *(member version, different)* | 1 hour, **club members only** | They have met you already, so it is shorter and warmer | **not built** |
| M2 / M3 | Same as A2 and A3 | 24 and 72 hours | No reason to differ | **not built** |

**Who gets which**

| Who | What we hold | What they get |
|---|---|---|
| Reached Magic Checkout, typed an email, left | email + often a number | A1, A2, A3 |
| Reached Magic Checkout, typed only a number | number only | **No email possible.** Manual WhatsApp only |
| Joined the club, added to cart, left before checkout | email + number | M1, A2, A3 — once the capture is built |
| Never joined, left before checkout | nothing | Nothing. Unreachable |

---

## C. WHATSAPP, sent by hand from the order screen

| # | Message | When you send it | Why it exists | Status |
|---|---|---|---|---|
| W1 | Order confirmed | Right after E1 | A human arriving where they already are | approved |
| W2 | Dispatched with tracking | With E2. Blocked until a tracking link is on the order | Tracking lands better on WhatsApp than email | approved |
| W3 | Has it arrived? | With E3 | Catches a delivery problem before it becomes a complaint | **draft, needs your words** |
| W4 | Weekly check-in | Weeks 1, 2, 3, 4 | The promise E3 makes. If this does not happen, E3 is a lie | **draft, needs your words** |
| W5 | Ask for a review | Week 3, alongside the email | Email gets the click, WhatsApp gets the reply | **draft, needs your words** |
| W6 | Store credit reminder | Day 75, with E5 | Only shows when the order actually has a credit | **draft, needs your words** |
| W7 | Abandoned cart, 1 hour | Manual, number-only drop-offs | The only route to someone who gave a number and no email | **not built** |

---

## D. The current WhatsApp copy, to edit

### W1 Order confirmed  (approved)
Hi {name}, thank you for your Soul Wave order.

Order {number} is confirmed, total {total}.

We prepare every kit by hand, check the contents and test the Punch Needle before packing. Your order is dispatched in 24 to 48 hours on working days (Monday to Friday).

Reply here any time, a real person reads this.

Weave Your Peace, Soul Wave

### W2 Dispatched  (approved)
Hi {name}, your Soul Wave kit is on its way.

Order {number} has been dispatched with {courier}. You can follow its journey here: {tracking}

Most orders arrive within 5 to 7 days after dispatch, depending on your location.

When it reaches you, please record a continuous unboxing video. It is the one thing we need if anything inside is damaged.

Weave Your Peace, Soul Wave

### W3 Has it arrived?  (DRAFT)
Hi {name}, your Soul Wave kit should have reached you by now.

Did everything arrive safely? If anything is missing or damaged, send us your unboxing video and we will sort it out.

### W4 Weekly check-in  (DRAFT)
Hi {name}, how is your Punch Needle project coming along?

If you are stuck on anything at all, send me a photo and I will help.

### W5 Ask for a review  (DRAFT)
Hi {name}, I hope you enjoyed making your kit.

If you have a minute, would you tell us how it went? It genuinely helps other beginners decide.

### W6 Store credit reminder  (DRAFT)
Hi {name}, you still have {amount} of Soul Wave credit from your last order.

Use code {code} at checkout whenever you are ready for your next design.


---

## E. THE EMAIL COPY, to edit

Order table and billing address are inserted by WooCommerce; they are marked, not written out.

### E1 Order confirmed

**Subject:** Your Soul Wave order #827 has been received!

> 1. ORDER RECEIVED   (sent the moment they pay)
> 
> Thank you for your order
> 
> Hi Asha,
> 
> Just to let you know, we have received your order, and it is now being processed.
> 
> Here’s a reminder of what you’ve ordered:
> 
> Thank you, Asha.
> 
> Your kit is being packed by hand. We check every kit and test the Punch Needle before it leaves us.
> 
> Your order is dispatched in 24 to 48 hours on working days (Monday to Friday). Your invoice is attached to this email.
> 
> *[order table]*

### E2 On its way

**Subject:** Your Soul Wave kit is on its way, order 827

> 2. ON ITS WAY   (sent when you mark the order Dispatched. Carries the tracking)
> 
> Your kit is on the way
> 
> Hi Asha, it is on its way.
> 
> Your kit has left us.
> Most orders arrive within 5 to 7 days after dispatch, depending on your location.
> 
> One small thing: please record a continuous unboxing video when it reaches you. It is the one thing we need if anything inside is damaged.
> 
> *[order table]*

### E3 It reached you  (NEEDS REWRITE)

**Subject:** Thank you for your Soul Wave order #827

> 3. THANK YOU   (sent when you mark it Completed. CARRIES THE COUPON)
> 
> Thank you for ordering from us
> 
> Hi Asha,
> 
> We have finished processing your order.
> 
> Here’s a reminder of what you’ve ordered:
> 
> Thank you, Asha.
> 
> Your kit is being packed by hand. We check every kit and test the Punch Needle before it leaves us.
> 
> Your order is dispatched in 24 to 48 hours on working days (Monday to Friday). Your invoice is attached to this email.
> 
> *[order table]*

### E6 Refunded

**Subject:** Your Soul Wave order #827 has been refunded

> 4. REFUNDED   (sent if you refund them)
> 
> Order refunded: 827
> 
> Hi Asha,
> 
> Your order from Soul Wave has been refunded.
> 
> Here’s a reminder of what you’ve ordered:
> 
> *[order table]*

### E4 Thank you and a review  (2 days after E3)

**Subject:** How is your Punch Needle kit going?

> Hi {name},
>
> Your kit has been with you a couple of days now. We hope the first stitches went well.
>
> If anything is not going to plan, tell us. Send a photo on WhatsApp and a real person will help you through it. That is what we are here for.
>
> And if you are enjoying it, a few words on Google would mean a great deal to us. We are a small team in Mumbai, and people deciding whether to try Punch Needle read what you write.
>
> **[Leave a review]**
>
> Either way, thank you for making something with us.
>
> Warmly, Urvi, Founder, Soul Wave

### E5 Your ₹100 is still waiting  (day 75)

Currently plain text. The 3-newest-kits block with add-to-cart buttons is still to build.

### E7 Sign in code

**Subject:** Your Soul Wave sign in code: 123456

> Hi there,
>
> Here is your code to sign in to Soul Wave:
>
> **312496**
>
> It works for the next ten minutes. If you did not ask for it, you can ignore this email, nothing will happen.
>
> Warmly, Soul Wave

### E8 Welcome to the Club  (they join the popup)

**Subject:** Welcome to the Soul Wave Club

> Hi there,
>
> You are in. Thank you for joining us.
>
> Here is what that means: new designs reach you before they reach the website, offers come your way now and then, and when there is something creative happening, you will hear about it.
>
> And when you place your first order, we send you a welcome coupon afterwards: ₹100 off your next kit, or ₹150 with a Combo or Super Combo.
>
> **[See the kits]**
>
> If you ever want to ask something, just reply to this email, or message us on WhatsApp. A real person answers.
>
> Warmly, Urvi, Founder, Soul Wave

### A1 Abandoned cart, 1 hour

**Subject:** Your evening could look a little different

> Hi {name},
>
> Imagine this: a quiet corner, your favourite drink, and a hoop in your hands. Soft, colourful yarn slowly filling in your design, one stitch at a time, until you are holding something you actually made.
>
> That is what is waiting in your cart.
>
> No supplies to hunt for, no skills needed. Your design is printed and ready, every kit is checked before it ships, and shipping is free across India.
>
> **[Finish My Order]**
>
> *[cart table]*
>
> Already have a Punch Needle? You can choose your kit without one, too.
>
> Have a question before you begin? Just reply to this email.
>
> Warmly, Team Soul Wave

### A2 Abandoned cart, 24 hours

**Subject:** You won't be doing this alone

> Hi {name},
>
> The thing most people say before they start is some version of "I am not crafty enough."
>
> Here is why that does not matter:
>   - **You do not need to draw.** Your design is already printed on the fabric. You just follow the lines.
>   - **You do not need to choose anything.** We spent over three months testing fabric, yarn and needles together, so everything in your kit is made to work as a set.
>   - **You learn by watching.** Step-by-step video tutorials show you exactly what to do, and you can pause and replay them as often as you like.
>
> And whenever you feel stuck, message us on WhatsApp. A real person from our team will reply within 24 to 48 hours, Monday to Saturday. Send us a photo of your piece and we will help you sort it out.
>
> Learning something new should feel exciting, not intimidating.
>
> **[Finish My Order]**
>
> **A little bonus:** order today and we send you a welcome coupon afterwards, ₹100 off your next kit. ₹150 with a Combo or Super Combo. Perfect for your second design, or a gift for someone you love.
>
> Warmly, Team Soul Wave

### A3 Abandoned cart, 72 hours

**Subject:** Is this for me? (Yes, it is)

> Hi {name},
>
> Two questions we hear a lot: "Am I too old for this?" and "Isn't this more of a girl thing?"
>
> The answer to both: no.
>
> 10 or 80, man or woman, if you have a little time, Punch Needle is for you. People of all ages are picking it up for the very first time.
>
> Here is what makes it easy for anyone to start:
>   - **A pen-sized tool.** You already know how to hold it.
>   - **Thicker yarn.** You can clearly see your stitches as your design takes shape.
>   - **A simple, repetitive motion.** Push the needle into the fabric, lift, and repeat. It gets easier with every stitch.
>
> You do not have to wait until you feel creative, confident, or ready. Sometimes, you just have to begin.
>
> **[Finish My Order]**
>
> *[cart table]*
>
> Want a different design, or thinking of gifting one? **[See all our designs]**
>
> I would love for you to experience your first Soul Wave moment.
>
> Warmly, Urvi, Founder, Soul Wave
