# Claude Coach

A daily coaching system for entrepreneurs using Claude Code as your accountability partner and business advisor.

## What It Does

Claude Coach turns Claude Code into your personal executive coach, helping you:

- **Stay accountable** with structured daily coaching sessions
- **Track relationships** that matter to your business growth
- **Manage your pipeline** from first contact to closed deals
- **Measure marketing impact** across social media platforms
- **Spot patterns** in what's working and what's blocking you

Start each day with a coaching session where Claude:

1. Reviews your current pipeline and upcoming actions
2. Helps you work through challenges and decisions
3. Tracks your progress and energy levels
4. Documents wins, insights, and next steps
5. Keeps you honest about what needs attention

All data stays local in markdown and YAML files - no external services, no subscriptions, just you and your coach.

## Key Features

### 📅 Daily Sessions
Structured coaching conversations that build a searchable history of your entrepreneurial journey.

### 👥 Contact Management
Rich profiles of key relationships with context for every interaction.

### 💰 Pipeline Tracking
Visual progress of opportunities from lead to close with clear next actions.

### 📊 Marketing Analytics
Track what content drives real business results, not just vanity metrics.

### 🎯 Command System
Quick commands like `/prep [name]` to get ready for important calls.

## Getting Started

```bash
# Clone the repository
git clone https://github.com/yourusername/claude-coach.git
cd claude-coach

# Customize with your information
edit CLAUDE.md  # Add your business details

# Start Claude Code
claude

# Begin coaching
/start-coaching
```

## File Structure

```
claude-coach/
├── CLAUDE.md                 # Your business profile & coaching instructions
├── sessions/                 # Daily coaching records
│   └── YYYY-MM-DD_session.md
├── contacts/                 # Relationship tracking
├── templates/                # Communication templates
├── scripts/                  # Helper scripts
├── pipeline.yaml             # Sales opportunities
├── marketing-social.yaml     # Content performance
└── .claude/commands/         # Custom Claude commands
```

## Feedback & Contributing

Contributions and feedback are always welcome! I'd love to hear about your clever hacks, prompts, or tools.

You can reach me at peat@refactormanagement.com, or [find me on LinkedIn](https://linkedin.com/in/peatbakke).

## Known Issues

- Claude has a hard time with dates. This is somewhat mitigated by the `scripts/date_context.sh` that Claude will run as part of the `/start-coaching` command, but pay attention to it.
- Claude still drifts into sycophantic validation mode. Whenever I get overly positive vibes, I tell it to channel Nassim Nicholas Taleb. 

## License

MIT - Free to use and modify for your business.
