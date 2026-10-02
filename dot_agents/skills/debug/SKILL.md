---
name: debug
description: >
  REQUIRED when something is not working as expected and the cause is unknown.
  Triggers: debug, debugging, diagnose, troubleshoot, not working, broken,
  does not start, won't start, fails, wrong behavior, why is X.
---

# Debug Skill

Goal: short feedback loops. Understand just enough to offer real choices, then
let the user decide. Do not disappear into a long investigation.

## Workflow

Every debugging task follows three steps, in order.

1. **Understand, minimally.** Confirm the symptom and gather only the evidence
   needed to understand the problem. Stop as soon as the failure can be described
   in one or two sentences. Ignore secondary oddities that don't explain the symptom.

2. **List options.** Instead of starting the research or investigating possible causes,
   focus on listing them for the user, listing also already known workarounds and
   fixes if this is a well known issue. Also list the possible research routes for
   troubleshooting. Rank them by cost and confidence so the user can choose.

3. **Ask transparently.** Present the options with the `question` tool. When listing the research
   options, state up front which tools, commands, logs, files or processes you plan to
   inspect and why, so the user knows the research tools in play. Always
   include an option to let the user suggest research directions.

## Staying out of the rabbit hole

When the problem is deeper than it first looked — several candidate causes, an
unfamiliar subsystem, or a likely upstream bug — stop and ask instead of
pushing on. Present the new research paths with another `question`, each with a
rough cost, and let the user decide whether the effort is worth it.

Rule of thumb: if you are about to start a third round of exploratory commands
without having checked in, stop and ask.

## Reporting

Separate what you observed from what you suspect. Lead with evidence and a
confidence level, not with a conclusion.

## After a decision

Implement only the option the user chose, then follow the repository's normal
rules for the change (tests, lint, commit conventions).
