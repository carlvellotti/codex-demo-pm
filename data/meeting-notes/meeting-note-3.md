# Customer Advisory Board Q1 2025

**Date:** January 17, 2025 10am-12pm PST
**Format:** Virtual (Zoom)
**Facilitator:** Alicia Chen (CPO)
**Note taker:** Rachel from Product

## Attendees (customers)
- Jennifer Wu - Sterling Capital (finance)
- Marcus Thompson - BrightWay Retail
- Dr. Ravi Patel - MedPoint Health (healthcare)
- Samantha Lee - Acme Consulting (prof services)
- David Park - TechStart Inc (tech startup)
- Amy Martinez - GreenBuild Construction

Internal: Alicia, Kevin (Sales), Dana (CS), Priya (Design)

---

Started with Alicia presenting Q4 2024 recap and Q1 roadmap
- showed metrics: 180% growth, 1200 teams, 18k DAU
- previewed offline mode, voice improvements, integrations

## Open Discussion - What's working

David (TechStart): our eng team LOVES the keyboard shortcuts. productivity up 40%
- uses it for sprint planning, bug tracking
- switched from Linear because TaskFlow simpler
- team of 15 all adopted it within 1 week

Amy (GreenBuild): game changer for construction sites
- foremen use voice input in field
- BUT (she has feedback later)

Samantha (Acme): consultants live in it
- client project tracking
- billable hours connected to tasks
- mobile app is great for traveling consultants

Jennifer (Sterling): mentioned it before - great for basic task mgmt, needs enterprise features
- compliance, security, audit trails

## Pain Points Discussion (got SPICY)

Marcus (BrightWay) went first:
OFFLINE MODE - this is critical
- loses tasks when wifi drops
- store managers frustrated
- "if this isn't fixed by March we might have to look at alternatives"
Kevin and Dana both took notes on this!!

Alicia: good news, we're prioritizing offline mode. starting development this sprint
Marcus: thank god. ill beta test if you need

Dr. Patel jumped in:
VOICE + MEDICAL TERMINOLOGY = disaster
- gave examples: "CABG" heard as "cabbage", "metoprolol" completely wrong
- concerns about HIPAA if voice transcripts stored in cloud
- wants custom vocab training

Priya asked: would you provide us medical term list?
Dr. Patel: absolutely, can pull from our EMR

Amy (GreenBuild): VOICE IN LOUD ENVIRONMENTS
- construction sites = jackhammers, machinery, wind
- voice barely works
- "its 50/50 whether itll understand me"

Alicia: we're adding noise cancellation this quarter
Amy: PLEASE. this would unlock so much value

Jennifer (Sterling) on SECURITY:
- needs SOC2 Type 2 (we have)
- wants SAML SSO (we dont have)
- wants audit logs (we have basic, she needs detailed)
- wants data residency options (we dont have)

"I love the product but my compliance officer is nervous. need enterprise features to expand usage beyond our ops team"

David (TechStart): INTEGRATIONS
- wants Jira sync
- wants GitHub issue connection
- wants Figma comment integration
"we use lots of tools. more TaskFlow integrates, more valuable it becomes"

Samantha (Acme): BILLING/TIME TRACKING
- consultants need to track billable hours
- wants integration with Harvest or built-in time tracking
- "if TaskFlow had this we could eliminate another tool from our stack"

## Feature Requests (Alicia asked for top 3 each)

Marcus (BrightWay):
1. Offline mode (duh)
2. Retail-specific templates
3. Better team collaboration view (see what everyone working on)

Dr. Patel:
1. Medical terminology for voice
2. HIPAA-compliant voice option
3. Role-based task assignment (any RN vs specific person)

Jennifer (Sterling):
1. SAML SSO
2. Enhanced audit logs
3. Salesforce integration

David (TechStart):
1. Developer API
2. Jira integration
3. Bulk editing tasks

Amy (GreenBuild):
1. Voice in noisy environments (being worked on!)
2. Photo attachments for tasks (we have this?? Dana flagged to show her)
3. Offline mode

Samantha (Acme):
1. Time tracking
2. Client portal (so clients can see project tasks)
3. Reporting/analytics for client updates

## Discussion: AI Suggestions Feature

Alicia asked: how's AI priority suggestions working?

Mixed feedback:

David: "pretty good, 70% accurate. sometimes suggests wrong priority but I just override"

Marcus: "doesn't understand retail rhythms. suggests inventory during peak hours. needs context about business patterns"

Jennifer: "suggested billing task over client emergency. AI doesn't understand finance priorities. I turned it off"

Dr. Patel: "in healthcare we manually prioritize by patient safety. dont trust AI for this yet"

Samantha: "actually works well for consulting. helps me balance client priorities"

Amy: "rarely use it. construction is too dynamic, priorities change hourly"

TAKEAWAY: AI suggestions work for some use cases, not others. Need:
- Industry-specific training
- Learning from user overrides
- Option to customize priority logic

Priya: what if AI learned from YOUR priority patterns?
Lots of interest in this!! David especially excited

## Pricing Discussion (Kevin led this)

Current: $3500/year average
Asked: would you pay more for premium features?

Jennifer: YES for enterprise (SSO, audit, compliance) - would pay 2x
Marcus: MAYBE for retail-specific features - would pay 30% more
Dr. Patel: YES for healthcare features - would pay 50% more
David: NO prefer keep it affordable, we're startup
Samantha: DEPENDS what's included
Amy: MAYBE if features save money elsewhere

Kevin asked about enterprise tier concept
- $5000-7500/year
- includes: SSO, audit logs, priority support, custom training, SLA

Jennifer, Dr. Patel, Samantha all interested
Marcus maybe if includes industry templates
David and Amy probably stay on standard tier

INSIGHT: opportunity for industry-specific premium tiers??

## Roadmap Feedback

Alicia showed Q1-Q2 roadmap:
Q1: offline mode, voice improvements, Slack, Google Calendar
Q2: templates, analytics, Teams integration

General reaction: GOOD but want more integrations faster

David: when's API coming?
Alicia: Q3 tentatively
David: that's when we can build custom integrations ourselves

Jennifer: when's SAML?
Alicia: Q2 if bandwidth allows
Jennifer: make it happen, blocking our expansion

Marcus: template library ETA?
Alicia: Q2
Marcus: i'll contribute retail templates

## Competitive Landscape Discussion

Alicia asked: what alternatives did you consider?

Common thread: Asana too complex, Monday too expensive, Todoist too simple, ClickUp overwhelming

What made them choose TaskFlow:
- AI/voice features (unique)
- Mobile-first (better than competitors)
- Price point (sweet spot)
- Simpler than enterprise tools
- More features than consumer tools

What might make them switch:
- If competitor adds good voice
- If offline mode doesn't ship
- If security concerns not addressed
- If integrations lag behind needs

## Action Items from Meeting

From customer requests:
- Marcus: share retail templates (Dana to coordinate)
- Dr. Patel: provide medical terminology list (Priya to coordinate)
- Jennifer: intro to compliance officer for requirements (Alicia to schedule)
- David: beta test API when ready
- Samantha: provide consulting workflow examples
- Amy: beta test noise cancellation (Sofia to loop in)

From Product team:
- Alicia: evaluate enterprise tier pricing
- Kevin: build ROI calculator for sales
- Dana: create better onboarding for photo attachments (Amy didn't know it existed!)
- Priya: research adaptive AI that learns from user behavior

## Wrap Up

Alicia thanked everyone, promised to:
- Share detailed notes
- Update them on offline mode progress
- Schedule 1:1s for deep dive on specific needs
- Do another CAB meeting in Q2

Overall sentiment: customers love product, frustrated by specific gaps, willing to help/beta test, concerned about competition catching up

CRITICAL: offline mode is TABLE STAKES. multiple customers mentioned it as churn risk

Next CAB meeting: April 2025

---

Side conversations after official meeting ended:

Marcus and Amy chatted about field worker use cases - similar needs!
Jennifer offered to intro us to 3 other wealth management firms
David asked about startup program pricing - Kevin following up
Dr. Patel mentioned MedPoint is expanding to 5 more clinics, wants volume discount

Rachel's personal take:
These customers are ENGAGED. they want us to succeed. but we cant let offline mode slip or we'll lose Marcus/Amy for sure. Enterprise features are real revenue opportunity with Jennifer's network. Voice quality impacts everyone. Q1 roadmap is right priorities.
