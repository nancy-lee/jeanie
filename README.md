# Nova

An assistant for capturing ideas and turning them into action. Built with Claude Code agents.

## What is this?

Nova is a structured workflow system that helps you:
1. **Clarify fuzzy ideas** through conversational questioning
2. **Assess viability** with market research and scoring
3. **Evaluate feasibility** through technical analysis
4. **Review usability** from a UX perspective
5. **Verify and blend** the three assessments into a single trustworthy score
6. **Get a clear call** — build, refine the idea first, or shelve — with prototype guidance
7. **Track active projects** from concept to execution

It's designed for builders who want a systematic way to evaluate product ideas before investing significant time.

## How it works

### The Workflow

```
New Idea (recognized → confirmed before intake)
    ↓
Brief Agent (clarifies through questions → ideas/<slug>/brief.md)
    ↓
Three Assessment Agents
    ├─ Viability (market size, competition, pricing)
    ├─ Feasibility (technical architecture, timeline, risks)
    └─ Usability (UX flows, friction points, design priorities)
    ↓
Critic-Synthesizer (verifies each for rigor, discounts weak scores, then blends)
    ↓
Blended Score + Synthesis + Recommendation (ideas/<slug>/assessment.md)
    ↓
Recommendation
    ├─ Build   → prototype, guided by the critic's "what to nail" list
    ├─ Refine  → sharpen the idea, then reassess
    └─ Shelve  → archive with the reasoning captured
```

The order is deterministic: the brief is saved before assessment runs, and
the critic always runs last — the blended score is only trustworthy after
each assessment has been independently verified. The critic doesn't just
score; it ends on a call (build / refine / shelve) and, when building, the
highest-leverage things a prototype needs to prove out.

### Claude Code Agents

Nova includes five specialized agents in `.claude/agents/`:

- **brief.md** - Clarifies fuzzy ideas through conversational questions
- **viability.md** - Market viability assessment (TAM, competition, pricing)
- **feasibility.md** - Technical feasibility assessment (architecture, timeline, risks)
- **usability.md** - UX assessment (user flows, friction points, design priorities)
- **critic.md** - Independently verifies the three assessments, discounts weak scores, blends them into a single score, and ends on a recommendation (build / refine / shelve) with prototype guidance

These agents run autonomously, research thoroughly, and save structured outputs into the project's own `ideas/<slug>/` folder (brief, three assessments, and the blended `assessment.md`).

## Getting Started

### Prerequisites

- [Claude Code CLI](https://github.com/anthropics/claude-code) installed
- Basic familiarity with command line

### Setup

1. **Clone or download this repository**
   ```bash
   cd ~/Developer  # or wherever you keep projects
   git clone https://github.com/nancy-lee/nova.git
   cd nova
   ```

2. **Run setup**
   ```bash
   ./setup.sh
   ```

   This creates:
   - `ideas/` directory (gitignored - your private work)
   - `archive/` directory (gitignored - completed projects)
   - `.nova/context.md` from template (gitignored - project state)

3. **Start Claude Code and run `/onboard`**

   ```bash
   claude
   ```

   Then type `/onboard` - Nova will ask you questions to build your personal context interactively. This helps Nova understand how you work.

   (You can also manually edit `.nova/user.md` if you prefer, or run `/onboard` again later to update it.)

4. **Optional: Add shell function**

   Add to your `~/.zshrc` or `~/.bashrc`:
   ```bash
   nova() {
     cd ~/Developer/nova && claude
   }
   ```

   Then you can start Nova from anywhere with: `nova`

### First Use

Start Claude Code in the nova directory:
```bash
cd ~/Developer/nova
claude
```

Try:
- "I have a product idea" - Nova confirms, then runs the brief agent to clarify it
- "Assess this idea: [description]" - Nova runs the three assessment agents, then the critic-synthesizer blends them into one verified score
- "What am I working on?" - Nova will check your active projects

## Project Structure

```
nova/
├── .claude/
│   ├── agents/          # Claude Code agent definitions
│   │   ├── brief.md
│   │   ├── viability.md
│   │   ├── feasibility.md
│   │   ├── usability.md
│   │   └── critic.md    # Verifies + blends the three assessments
│   └── skills/          # Custom slash commands
│       ├── onboard/
│       │   └── SKILL.md # Interactive context builder
│       ├── wakeup/
│       │   ├── SKILL.md # Session startup routine
│       │   └── status-board-template.html # Kanban status board template
│       └── wrap/
│           └── SKILL.md # Session wrap-up routine
├── .nova/
│   ├── context.md       # Project state, patterns, active work (gitignored)
│   ├── user.md          # Your personal context (gitignored)
│   └── sessions/        # Session logs (gitignored)
├── ideas/               # Your private work (gitignored)
│   └── <project-name>/ # All artifacts for a project (brief, design, plan files)
├── archive/             # Completed projects (gitignored)
├── templates/           # Reusable templates and examples (committed)
│   ├── examples/        # Example outputs from agents
│   ├── context.md.template
│   ├── idea.md
│   └── user.md.template
├── CLAUDE.md            # Instructions for Nova (auto-loaded)
└── README.md            # This file
```

## Examples

See `templates/examples/` for sample outputs from each agent:
- `example-brief.md` - What a clarified product brief looks like
- `example-viability.md` - Market viability assessment with scoring
- `example-feasibility.md` - Technical feasibility analysis
- `example-usability.md` - UX assessment and priorities

## Philosophy

**Start simple, evolve organically.**

Nova doesn't force structure upfront. As you use it:
- Patterns emerge (tracked in `.nova/context.md`)
- Workflows get formalized when needed
- The system grows based on actual usage

**Markdown-first.**

Everything is plain text, version-control friendly, and tool-agnostic. Your ideas aren't locked in a proprietary format.

**Private by default.**

`ideas/` and `archive/` are gitignored. Your private thinking stays private. Only the framework is shared.

## Customization

Agents and skills are standard Claude Code features. Edit the files in `.claude/agents/` and `.claude/skills/` to customize Nova's behavior, or add new ones. See the [Claude Code docs](https://docs.anthropic.com/en/docs/claude-code) for details.

### Change Project Structure

Update `.nova/context.md` to track different patterns or organize ideas differently. Nova adapts to your working style.

## Skills

Nova has custom skills for common workflows:

### `/onboard` - Build Your Context
Creates or updates your `.nova/user.md` through conversational questions.

**When to use:** First time setup, or when your situation/preferences change.

**What happens:**
- If user.md exists, shows you what's there and asks what to update
- Asks 5-6 questions about how you think, work, and build
- Iterative conversation loop - you can refine answers until they feel right
- Writes structured user.md based on your responses
- Backs up existing file before overwriting if starting fresh

### `/wakeup` - Start Session
Triggers Nova to load context and greet you with a summary of where you left off.

**When to use:** Start of each session to ensure Nova has read your current state.

**What happens:**
- Reads Active Projects from context.md
- Checks recent session logs for continuity
- Greets you with summary of each project's phase, next steps, and blockers
- Generates and opens a kanban **status board** (`.nova/status-board.html`) sorting projects into Stalled / Needs attention / In progress / On hold, with 7-day stall detection
- Signals ready to work

### `/wrap` - End Session
Triggers Nova to review and close out your work session.

**When to use:** End of day, switching projects, or after significant work.

**What happens:**
- Reviews today's session log for completeness
- Updates "Active Projects" in context.md with current state
- Checks for new patterns to track in "Patterns to Watch"
- Summarizes next actions for each project

---

**Note:** As Nova tracks your patterns in "Patterns to Watch", it may suggest creating new skills for repeated workflows. Skills evolve based on actual usage, not premature planning.

## How Nova Tracks Your Work

**On startup**, type `/wakeup` to trigger Nova's startup routine:
1. Reads `.nova/context.md` - Checks "Active Projects" for current work
2. Reads `.nova/user.md` - Your personal context and working style
3. Checks `.nova/sessions/` - Recent session logs if needed for continuity
4. **Greets you** with a summary of where you left off (Active Projects status, next steps, blockers)
5. **Opens a kanban status board** - Visual view of every project sorted by state, with stall detection

**During sessions**, Nova:
- **Updates session log continuously** after completing significant work (decisions, files created, problems solved)
- Updates "Active Projects" in context.md as work progresses
- Watches for repeated requests (logs in "Patterns to Watch")
- Suggests workflows when patterns emerge

**At session end**, run `/wrap` to trigger final review:
- Reviews session log for completeness
- Ensures "Active Projects" reflects current state
- Checks if new patterns should be added
- Confirms all key decisions and next steps are documented

**Session logs include:**
- What happened (context and outputs)
- Key decisions (table format)
- Files created/updated
- Lessons learned
- Active Projects status
- Next actions

## Use Cases

- **Product validation** - Quickly assess if an idea is worth pursuing
- **Competitive research** - Understand market landscape before building
- **Technical planning** - Identify risks and architecture decisions early
- **Portfolio management** - Track multiple ideas from concept to launch
- **Learning tool** - See how ideas evolve from fuzzy to focused

## Who is this for?

- Builders who have lots of ideas and need systematic evaluation
- Product managers exploring side projects
- Founders doing customer discovery
- Anyone curious about Claude Code agent setups

## Contributing

This is currently a personal tool being shared as a reference. If you fork it:
- Customize agents to your domain (e.g., hardware, B2B, consumer)
- Add new assessment dimensions (legal, regulatory, etc.)
- Create domain-specific templates
- Share what you learn

## Why "Nova"?

A nova is a spark that flares into something brilliant. So are the best ideas.

## License

MIT - use it, modify it, make it your own.
