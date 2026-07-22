---
name: wrap
description: End session - review session log, update Active Projects, confirm completeness
---

When the user runs `/wrap`, perform the following session end routine:

1. **Review today's session log** (`.nova/sessions/YYYY-MM-DD.md`)
   - Check if all significant work is documented
   - Ensure key decisions have rationale
   - Verify files created/updated are listed
   - Confirm lessons learned are captured

2. **Update Active Projects** in `.nova/context.md`
   - Ensure each project shows: current phase, next step, blockers
   - Reflect any progress made during this session
   - Set `Last Active:` to today's date for any project touched this session

3. **Check for new patterns**
   - Review session for repeated requests or behaviors
   - Add to "Patterns to Watch" in `.nova/context.md` if count reaches threshold

4. **Update MEMORY.md**
   Distill current state into `~/.claude/projects/.../memory/MEMORY.md`:
   - Active Projects: one line each — phase and next step only
   - Key preferences observed this session (if any new ones)
   - Keep it under 150 lines — trim anything redundant or stale
   This ensures the next session's auto-loaded context reflects today's progress.

5. **Confirm completeness**
   - Tell user what was reviewed
   - Highlight any gaps found and filled
   - Summarize next actions for each active project

This is a final review checkpoint - the session log should already be updated throughout the day after significant work.
