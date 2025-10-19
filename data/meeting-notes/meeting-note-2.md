# Engineering Sprint Planning - Sprint 23

Date: Jan 16 2025 2pm-4pm
Present: Marcus (eng lead), Sofia, Tyler, Kenji, Amara, Jordan
Missing: Dev (sick)

## Sprint 22 Retrospective (quick)

What went well:
- shipped notification system on time
- new design system integration smooth
- good collaboration between FE and BE teams

What didnt:
- underestimated testing effort for voice updates
- production bug on Friday (cache invalidation issue)
- tech debt piling up in task sync module

Tyler: we really need to allocate time for tech debt
Marcus: agreed. lets budget 20% of each sprint for tech debt/bugs going forward
DECISION: each engineer gets 1 day per 2-week sprint for tech debt

## Sprint 23 Planning - Priorities from product

Alicia wants:
1. Voice noise cancellation
2. Start on offline mode foundation
3. Slack integration
4. Bug fixes from backlog

Marcus: thats aggressive for 2 weeks but lets see

### Voice Noise Cancellation

Sofia volunteering to lead
Research done: can use Web Audio API for preprocessing before sending to Whisper
Steps:
- implement noise gate
- add bandpass filter
- test with various background noise (music, conversations, traffic)
- update mobile app to use new pipeline

Sofia estimate: 8 story points (basically full sprint for her)

Tyler: do we need this in web app too or just mobile?
Marcus: start with mobile (80% of voice usage), add web later if time

Jordan: what about testing? need recordings with different noise levels
Sofia: I can create test suite but need QA help
Marcus: loop in Dana from CS, she has customer recordings we can use (with permission)

### Offline Mode Foundation

Big project, need to break down
Kenji: I looked into this. Main pieces:
- local storage layer (IndexedDB)
- sync queue
- conflict resolution
- offline indicator UI

Kenji: foundation = storage + queue. 13 story points
Amara: I can pair on this. We'll need caching strategy too
Decision: Kenji + Amara on offline foundation
GOAL: have basic local storage working by end of sprint, sync in next sprint

Tyler asked good question: what about attachments in offline mode?
Marcus: lets scope that out for now. Text tasks only in V1
Kenji: makes it way simpler, good call

### Slack Integration

Jordan: I can take this. Slack API is pretty straightforward
Features for V1:
- create tasks from Slack messages
- post task updates to channel
- slash command to create task from Slack

Jordan estimate: 5 story points

Marcus: do we need OAuth setup?
Jordan: yeah but Slack docs are good, shouldnt be hard
Tyler: make sure to handle rate limits
Jordan: good catch, will add that

### Bug Backlog

Current P0/P1 bugs: 12
Marcus asked who can take bugs
Tyler: I can do bugs + code review support
Estimate: 5 points worth of bugs

## Capacity Check

Total team capacity: ~50 story points (with Dev out)
Committed so far:
- Voice: 8 pts (Sofia)
- Offline: 13 pts (Kenji + Amara)
- Slack: 5 pts (Jordan)
- Bugs: 5 pts (Tyler)
= 31 points

Remaining: 19 points

Marcus: lets add:
- Google Calendar integration spike (3 pts) - Jordan
- Voice feature flag rollout (2 pts) - Sofia
- Performance optimization (5 pts) - Tyler
- Code review, meetings, support = rest

SPRINT GOAL: "Enable offline-first mobile experience and improve voice quality"

## Technical Discussions

Sofia: for voice noise cancellation, considering whether to process client-side or server-side
Pros of client: lower latency, less bandwidth
Cons of client: battery drain on mobile
DECISION: try client-side first, can move to server if battery is issue

Kenji raised concern about IndexedDB quota limits on iOS
- iOS Safari limits to 50MB
- could be problem for users with thousands of tasks
Marcus: lets add pagination then. load last 500 tasks locally, rest on-demand
Amara: makes sense, Ill design the data structure for that

Jordan: Slack integration - should tasks created from Slack auto-tag with #slack?
Marcus: yeah good idea for filtering
Also add deep link back to Slack message

Tyler: found performance issue in task list rendering when >1000 tasks
Affects ~15% of power users
Can we virtualize the list?
Marcus: yes good catch add that to your performance work

## Dependencies and Risks

DEPENDENCY: voice testing needs customer recordings (waiting on Dana)
Sofia: I can start with synthetic noise tests while we wait

RISK: offline mode is complex, might spill into sprint 24
Marcus: thats ok, we scoped it as foundation only. Full offline will take 3-4 sprints total

RISK: what if Slack API changes?
Jordan: unlikely but Ill set up webhook for Slack changelog notifications

## Action Items Before Sprint Start

- Marcus: update Jira with all stories
- Each dev: break down stories into tasks by Friday
- Sofia: schedule sync with Dana re: test recordings
- Kenji: write technical design doc for offline architecture
- Jordan: get Slack API credentials from IT
- Tyler: prioritize bug list

## Daily Standups

Switching to async standups in Slack for this sprint (experiment)
Post by 10am:
- What I did yesterday
- What Im doing today
- Any blockers

Sync standup only if someone has blocker

## Random Notes

- Jordan asked about conference budget for React Summit - Marcus will check with Alicia
- Team happy hour next Friday?? Tyler organizing
- Kenji mentioned wanting to experiment with new state management library - Marcus said use spike time for exploration
- Sofia needs better headphones for voice testing - submit expense request

Sprint 23 starts Monday Jan 20
Sprint review: Feb 2

NEXT PLANNING: Jan 30 for Sprint 24

---

Personal note from Marcus: this sprint is packed. if anything slips itll be calendar integration spike. offline mode is critical cant slip on that.
