# /onboard - Build Your User Context

When the user types `/onboard`, help them create their personal context file (`.nova/user.md`) through conversational questions.

## Steps

1. **Check if user.md exists**
   - Read `.nova/user.md` if it exists
   - If it has real content (not just template):
     - Show them a summary of what's currently there
     - Ask which sections they want to update: "What would you like to update? (Current Situation / How You Think / What You Build / How You Work / Working With Nova / Start Fresh)"
   - If starting fresh: Back up existing file to `.nova/user.md.backup-[timestamp]`

2. **Explain the purpose** (only for new users or starting fresh)
   - Brief (1-2 sentences): "I'll ask you some questions to understand how you work. This helps me give better suggestions and match your style."

3. **Ask questions conversationally**
   - For updates: Ask targeted questions about the sections they want to change, referencing what's currently there
   - For fresh start: Ask 5-6 questions covering these topics (use AskUserQuestion for multiple choice where helpful):
     - **Current situation**: What's your context right now? (role, goals, constraints)
     - **How you think**: What are your mental models? (systems thinker, frameworks-first, etc.)
     - **What you build**: What kinds of things do you create? (tools, B2B, consumer apps, etc.)
     - **How you work**: What's your working style? (fast iteration, careful planning, solo/collaborative)
     - **Preferences with Nova**: How should I assist you? (one step at a time vs options, precise language, etc.)
   - **IMPORTANT**: This is a conversation loop. After initial questions, ask follow-ups based on their answers. Clarify vague responses. Let them refine until it feels right.

4. **Write the user.md file**
   - If updating: Keep unchanged sections, rewrite only what they want to update
   - Structure it with clear sections:
     - ## Current Situation
     - ## How [Name] Thinks
     - ## What [Name] Builds
     - ## How [Name] Works
     - ## Working With [Name]
   - Use their actual words where possible
   - Be specific, not generic
   - Keep it concise (1-2 paragraphs per section max)

5. **Confirm completion**
   - Tell them: "Your context is saved to `.nova/user.md`. You can edit it anytime or run `/onboard` again to update."
   - Suggest: "Ready to start? Type `/wakeup` to begin, or share a product idea."

## Tone

- Friendly and conversational
- Don't make it feel like a form
- Keep questions short and clear
- Use their language in the final user.md
