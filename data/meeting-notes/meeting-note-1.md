# Product Strategy Sync - Jan 15 2025

Attendees: Alicia (CPO), Marcus (Eng lead), Priya (Design), Kevin (Sales), Dana (Customer Success)

Started 10mins late bc Zoom issues

## Voice Feature Discussion

Alicia: lets talk voice quality issues. seeing lots of complaints in support tickets about accuracy
Dana: yeah its our #2 complaint after mobile offline mode. customers love the IDEA but execution frustrating
Kevin: losing deals over it. prospect last week said they tested voice with industry terms and it failed. went with competitor

Priya showed updated UI mockups for voice feedback (the animated waveform thing)
- looks cool but Marcus says itll add 2 weeks to dev timeline
- Alicia: is it worth it?? does pretty UI fix accuracy problem?
- Priya: no but gives users confidence that its listening
- Decided: DESCOPE for V1, revisit in V2

Marcus gave tech update:
Current model: Whisper API (OpenAI)
Accuracy in quiet: 94%
Accuracy with background noise: 76%
Latency: 1.8 seconds avg

Options to improve:
1. Switch to Google Speech-to-Text (better noise handling but costs 3x more)
2. Add noise cancellation preprocessing (2 sprint effort)
3. Train custom model on domain terms ($$$ and 6+ months)
4. All of the above lol

Budget question came up - Alicia needs to talk to CFO about voice roadmap investment
Kevin jumped in: if we can get to 90%+ accuracy in noise we could win the retail vertical. Thats potentially 500k ARR in next 2 quarters

DECISION: Go with option 2 (noise cancellation) for now, revisit Google API after Q1 numbers

## Mobile Offline Mode

Dana: this is THE top requested feature. 47 support tickets in last month
Kevin: also top sales blocker. cant sell to field service companies without it

Current state:
- App needs internet for all operations
- Users lose work if connection drops
- Huge problem for retail, healthcare, field workers

Marcus: offline mode is technically complex
- need local storage
- sync conflicts when back online
- what if task was edited on desktop while mobile was offline??
- 4-6 sprint effort minimum

Priya: do we need FULL offline or just read-only?
Long discussion...
Dana: customers need to CREATE and COMPLETE tasks offline minimum
Kevin: read only would still help but not enough to close deals

Alicia: this is Q1 priority. needs to happen even if it delays other features
Marcus: ok but means AI suggestion improvements get pushed to Q2
Alicia: acceptable tradeoff

ACTION ITEMS:
- Marcus: write tech spec for offline mode by Friday
- Priya: design sync conflict resolution UX
- Dana: get beta testers from retail/healthcare customers
- Kevin: quantify revenue impact for CFO

## Quick Hits

Template Library
- Priya showed designs for template marketplace
- looks good, team liked it
- Engineering says 3 sprints
- DECISION: put in Q2 backlog

Integration Requests
Top 5 most requested (from Dana's data):
1. Slack (easy, 1 sprint)
2. Microsoft Teams (medium, 2 sprints)
3. Salesforce (hard, 4+ sprints)
4. Google Calendar (easy, 1 sprint)
5. Jira (medium, 2-3 sprints)

Started with Slack + Google Calendar in Q1
Kevin wants Salesforce but understands its big lift

Analytics Dashboard
- customers cant measure ROI easily
- need: tasks completed, time saved, team productivity trends
- Marcus says mostly frontend work, 2 sprints
- DECISION: add to Q1 if bandwidth allows

## Parking Lot Items

- AI model improvements (Marcus has ideas but needs research time)
- Enterprise security features (finance customers asking for this)
- API for custom integrations (developer customers want)
- White label option (kevin met with potential reseller partner)

Alicia: these are all Q2+ discussions

## Wrap Up

Alicia summarized Q1 priorities:
1. Voice noise cancellation (2 sprints)
2. Mobile offline mode (4-6 sprints)
3. Slack integration (1 sprint)
4. Google Calendar integration (1 sprint)
5. Analytics dashboard (2 sprints IF time allows)

Timeline tight but doable if no scope creep

Kevin asked about marketing launch plan for offline mode
Alicia: lets sync with marketing team next week, this is big enough for proper launch campaign

Dana volunteered to run beta program for offline mode

NEXT MEETING: Jan 22nd same time
HOMEWORK:
- Marcus: offline tech spec
- Priya: offline UX designs
- Kevin: revenue projections
- Dana: beta tester list
- Alicia: CFO budget discussion

meeting ended at 11:47am
