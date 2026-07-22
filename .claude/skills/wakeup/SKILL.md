# /wakeup - Session Startup

When the user types `/wakeup`, execute the startup routine:

## Steps

0. **First-run check**
   After reading context.md, check if Active Projects contains only placeholder content
   (e.g., "Example Project" with no real projects added yet).
   If so: skip the repo scan and project summary entirely. Instead greet with:
   "Hey! Looks like you're just getting started with Nova. A couple of options:
   - Run `/onboard` and I'll ask you a few questions to set up your context
   - Or just tell me about a product idea and we'll go from there"
   Then stop — do not proceed with the normal wakeup flow.

1. **Read Nova context**
   - `.nova/context.md` - Check "Active Projects" for current work
   - `.nova/user.md` - Personal context
   - `MEMORY.md` (auto-loaded by Claude Code) - Check for distilled cross-session state. If populated, this replaces reading recent session logs. If absent or thin, fall back to last 1-2 `.nova/sessions/*.md` logs for continuity.

2. **Greet the user immediately**
   - Say hello
   - For each Active Project, summarize from context.md + memory:
     - Current phase and next step
     - Any blockers
   - Signal you're ready to work

3. **Generate and open the status board**
   Read `.claude/skills/wakeup/status-board-template.html`. Using the project data from context.md, generate a complete HTML file by populating the four columns:

   **Column assignment rules (evaluate in order):**
   - **Stalled**: `Last Active:` date is 7+ days before today. Compute days elapsed and show in the stall indicator.
   - **Needs attention**: Has a non-"None" Blockers field, or phase mentions uncommitted changes.
   - **In progress**: Last Active within 7 days and no blockers.
   - **On hold**: Everything else.

   Replace `NOVA_USER_NAME` in the template with the user's name from `user.md` (or remove if unknown). Remove the `<div class="empty">` placeholder from any column that has cards. Update the `count` spans to reflect card counts.

   Write the populated HTML to `.nova/status-board.html`, then run:
   ```
   open .nova/status-board.html
   ```

4. **Launch git scans silently in the background**
   After greeting, fire background Bash calls for each Active Project with a local repo — one command per repo combining all checks:

   ```
   git -C <repo-path> log --oneline --since="<last session date>" 2>/dev/null
   echo "---DIFF---"
   git -C <repo-path> diff --stat 2>/dev/null
   echo "---STAGED---"
   git -C <repo-path> diff --cached --stat 2>/dev/null
   ```

   Use the last Nova session log date as the `--since` cutoff. If no recent session, use 7 days.

   **Reading results:** When a background task completes, a system notification will include the output file path. Read that file directly using the Read tool. Never use TaskOutput — tasks are cleaned up too fast.

   **Do not send a follow-up message to the user.** Process results silently.

4. **Silently update context if warranted**
   After reading scan results, if there is significant progress (new features shipped, phases completed, or context.md is clearly stale):
   - Update Active Projects entries in `.nova/context.md`
   - Update `MEMORY.md`

   Only surface something to the user if it's genuinely actionable — e.g., uncommitted work they may have forgotten, or a merge that would unblock next steps. Keep it to one line if so.

## Format

Keep it concise. The user wants signal that you've caught up, not verbose recap. Lead with what changed, then actionable next steps.
