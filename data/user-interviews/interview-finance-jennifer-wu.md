# INTERVIEW TRANSCRIPT - Jennifer Wu
Jan 14 2025
VP of Operations, Sterling Capital Advisors
Financial services / wealth management
Team size: 32 people
TaskFlow user since: Sept 2024

## Interview Notes (somewhat messy - transcribed from recording)

JW: We're a mid-size wealth management firm, about 3.2 billion AUM, serve ~400 high net worth clients. Before TaskFlow we used combination of Outlook tasks and a compliance tracking system that cost us $40k/year

Why switched: compliance tracking system was overkill for day-to-day tasks, Outlook tasks didnt have collaboration features, nothing worked well on mobile

## Current TaskFlow Usage

Primary workflows:
- Client onboarding (KYC, account setup, transfer paperwork)
- Quarterly review prep
- Compliance tasks (trade confirmations, quarterly reports, annual audits)
- Internal projects

Team breakdown:
- 12 financial advisors
- 8 client service associates
- 6 ops/compliance
- 4 marketing
- 2 IT

About 28 of 32 actively use TaskFlow daily

## What's Working

Voice input for client notes after meetings = GAME CHANGER
"Advisor finishes client meeting, walks to car, dictates follow-up tasks while memory is fresh. Before they'd forget half of it by time they got back to office"

Template we created for client onboarding cut onboarding time from 12 days to 6 days avg

Mobile access crucial for advisors who travel to client offices

AI priority suggestions are "pretty good" - understands compliance deadlines are hard deadlines

## Pain Points (she had a list lol)

1. VOICE + COMPLIANCE = PROBLEM
Financial services has strict regulations about client data
Voice transcripts go to TaskFlow servers (cloud)
Their compliance officer has concerns about PII/NPI in task descriptions
"We need on-premise voice processing or at least guaranteed data residency"

2. Lack of audit trail
Compliance needs to see: who created task, when, any edits, who completed it, when
TaskFlow shows some of this but not detailed enough for audit purposes
Example: if advisor marks "send trade confirmation" as complete, need proof of WHEN and supporting docs

3. Integration with financial software
Use Salesforce for CRM, Redtail for client management, Schwab/Fidelity for custodial
Want tasks to auto-generate from:
- New client in Salesforce → trigger onboarding workflow
- Trade execution → auto-create compliance review task
- Client birthday in Redtail → create outreach task

Currently using Zapier as middleman but its clunky

4. Recurring tasks with variation
Quarterly client reviews follow same pattern but need client-specific customization
Current recurring task feature too rigid
Want: "template that repeats but allows modifications each time"

5. Security / access controls
Junior associates shouldn't see senior advisor's confidential client tasks
Need better role-based permissions
Also want IP whitelisting - only allow access from office network for compliance tasks

## Competitive Analysis (her words)

Tried Asana - "felt like managing construction projects not financial workflows"
Tried Wrike - "way too complex, advisors would never adopt it"
Tried ClickUp - "feature bloat, took 2 weeks just to configure"
Looked at specialized fintech tools - "either super expensive or missing basic PM features"

TaskFlow is "Goldilocks solution" - not too simple, not too complex, BUT needs security/compliance hardening

## Pricing / ROI

Paying $279/month for 32 users
Replaced:
- $40k/year compliance tracking system
- $1,200/year Outlook add-ons
- Countless hours of manual tracking

ROI calculation she did:
- Saved 15 hours/week in ops time = ~$45k/year
- Faster onboarding = can take on 2-3 more clients/quarter = $150k+ revenue impact
- Reduced compliance errors = avoided potential fines (hard to quantify but HUGE)

Would pay UP TO $500-600/month for:
- Enterprise security features
- Compliance audit trail
- Financial services integrations
- On-premise voice option

## Interesting Use Cases

1. M&A deal coordination
Recently acquired smaller firm, used TaskFlow to track 200+ integration tasks
"Honestly one of best uses of product. Kept entire team aligned through chaos of merger"

2. Compliance calendar
Built recurring task template for all regulatory deadlines
Form ADV updates, 5500 filings, state registrations, etc
Auto-assigns to compliance team with 30-day heads up

3. Client emergency protocols
If client passes away, triggers workflow with 40+ tasks
Notify family, freeze accounts, prepare estate docs, coordinate with attorneys, etc
"Morbid but necessary. Having it templated means we handle worst moments professionally"

## What would make them expand usage

Currently just ops/advisory teams use it
Could expand to:
- Marketing campaign management
- IT project tracking
- HR onboarding for new hires
- Investment committee meeting prep

Blockers: need better security posture, more granular permissions

## NPS and Sentiment

NPS score: 7.5/10

Would recommend to other RIAs: "Yes but with caveat that they need to build their own compliance guardrails"

Biggest risk of churn: If competitor launches finance-specific version with built-in compliance features

## Quotes Worth Saving

"In financial services, good enough isn't good enough when it comes to compliance. TaskFlow is great for productivity but needs enterprise-grade security."

"Our advisors are 45-65 years old. The fact that they actually adopted TaskFlow says a lot. It's intuitive enough for people who remember fax machines."

"Voice input is incredible until someone dictates a task with client account numbers or social security info. Then it's a compliance nightmare."

"We've built workarounds for security concerns but we shouldn't have to. These should be built-in features for enterprise customers."

## Action Items from Interview

- She'll intro us to their compliance officer for detailed requirements session
- Can provide sanitized examples of their financial workflow templates
- Willing to pilot enterprise security features if we build them
- Offered to speak at our webinar about TaskFlow in regulated industries

Next steps:
- Schedule call with compliance officer
- Send over enterprise security roadmap if we have one
- Follow up in Q2 about integration plans

---

PERSONAL NOTE: Jennifer is sharp, knows exactly what she needs. If we can solve compliance/security for her we could unlock entire wealth management vertical. She mentioned knowing 15+ other RIA VPs who face same issues.
