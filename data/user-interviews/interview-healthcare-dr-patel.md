# User Interview - Dr. Ravi Patel
Date: Jan 10 2025
Role: Clinical Operations Manager
Organization: MedPoint Health Systems (Healthcare)
Duration: ~38 mins

## Raw Notes

started using taskflow about 4 months ago for managing clinical staff schedules and patient care tasks

PAIN POINTS:
- voice input doesn't understand medical terminology at all. tried to say "schedule pre-op consult for CABG patient" and it created task for "cabbage patient" lol
- team is doctors and nurses, half of them are 50+ and don't want to learn new software. Need something SIMPLE
- integration with Epic (our EMR) is nonexistent. have to manually copy patient info over

What's working well?
Mobile app is clutch. Doctors can update tasks between patient visits. Better than our old system (literal paper checklists)

Feature requests:
1. HIPAA compliant voice mode - needs to understand medical terms
2. Epic integration or at least HL7 support
3. Patient-specific task templates (pre-op, post-op, discharge planning)
4. Ability to assign tasks by role not just person (any available RN vs Sarah specifically)

talked about a use case: discharge planning workflow
- currently 47 steps (!)
- involves care coordinator, nurse, pharmacist, social worker, billing
- lots of dependencies - cant schedule followup until insurance approves, cant discharge until pharmacy delivers meds
- TaskFlow helps but template would save 30 mins per patient

When asked about AI suggestions:
"honestly dont trust it yet. suggested we prioritize billing tasks over patient care tasks because of deadlines. that's backwards for us. patient safety > billing every time. needs to learn healthcare priorities"

Asked about pricing - currently paying $89/month for 25 users. Would pay more for healthcare-specific features. Mentioned competitors:
- looked at Asana but too complex
- Monday.com felt like project mgmt not task mgmt
- ClickUp was overwhelming, too many features

Mobile usage: 65% of tasks created on mobile (huge!)  doctors prefer voice input on phone vs typing

Integration wishlist:
- Epic EMR
- Doximity (doctor messaging)
- On-call scheduling tools
- Prescription tracking

## Key Quotes
"I need this to work for 55 year old cardiologists who barely use email. If its not dead simple they wont adopt it"

"The voice thing is almost there. When it works its magic. But one bad transcription of a patient name or medication and we lose trust"

"We're not managing projects, we're managing human lives. The AI needs to understand that context"

Would they recommend? Yes with caveats. Good for basic task mgmt, not ready for complex clinical workflows yet.

NPS score: 7/10

Action items for product team:
- medical terminology training for voice AI
- healthcare template library
- role-based assignment
- EMR integration research (start with Epic, Cerner)
