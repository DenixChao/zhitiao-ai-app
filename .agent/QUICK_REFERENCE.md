# Antigravity Awesome Skills - Quick Reference

## Quick Commands

### Browse All Skills
```bash
# List all available skills
ls .agent/skills/skills/

# Count total skills
ls .agent/skills/skills/ | wc -l

# Search for specific skills
ls .agent/skills/skills/ | grep -i [keyword]
```

### Search Skills Index
```bash
# View full skills index
cat .agent/skills/skills_index.json

# Search for skills by keyword
cat .agent/skills/skills_index.json | grep -i [keyword]
```

### Read a Skill
```bash
# Read a specific skill's documentation
cat .agent/skills/skills/[skill-name]/SKILL.md

# Examples:
cat .agent/skills/skills/stripe-integration/SKILL.md
cat .agent/skills/skills/tdd/SKILL.md
cat .agent/skills/skills/react-patterns/SKILL.md
```

## Popular Skills by Category

### API Integrations
- `stripe-integration` - Payment processing
- `firebase-integration` - Backend as a service
- `supabase-integration` - PostgreSQL backend
- `vercel-deployment` - Deployment platform
- `algolia-search` - Search functionality

### Development Patterns
- `tdd` - Test-driven development
- `react-patterns` - React best practices
- `api-patterns` - REST API design
- `architecture` - Software architecture
- `backend-guidelines` - Backend development

### AI & Machine Learning
- `langgraph` - LangChain workflow framework
- `crewai` - Multi-agent systems
- `rag-engineering` - Retrieval-augmented generation
- `agent-tool-builder` - Building AI agent tools
- `ai-agents-architect` - AI agent architecture

### Security & Testing
- `ethical-hacking` - Security testing
- `api-fuzzing-bug-bounty` - API security
- `aws-penetration-testing` - Cloud security
- `burp-suite-testing` - Web app security
- `metasploit` - Penetration testing

### Marketing & Growth
- `seo` - Search engine optimization
- `copywriting` - Marketing copy
- `email-sequences` - Email marketing
- `app-store-optimization` - Mobile app marketing
- `landing-page` - Landing page optimization

### Infrastructure & DevOps
- `docker-compose` - Container orchestration
- `github-actions` - CI/CD
- `shell-scripting` - Automation
- `performance-optimization` - Performance tuning

## How to Use Skills with Claude Code

### Method 1: Let Claude Auto-Discover
Just start working, and Claude will automatically check for relevant skills:
```
User: "Help me integrate Stripe payments"
Claude: [Automatically checks for stripe-integration skill and applies it]
```

### Method 2: Explicitly Request a Skill
```
"Use the stripe-integration skill to help me set up payments"
"Apply the TDD skill patterns to this feature"
"Check if there's a skill for deploying to Vercel"
```

### Method 3: Browse First, Then Request
```bash
# Find skills
ls .agent/skills/skills/ | grep -i stripe

# Read the skill
cat .agent/skills/skills/stripe-integration/SKILL.md

# Then ask Claude to apply it
"Apply the patterns from the stripe-integration skill"
```

## Common Workflows

### Starting a New Feature
1. Think about what you need (API, testing, deployment, etc.)
2. Browse relevant skills: `ls .agent/skills/skills/ | grep -i [topic]`
3. Let Claude apply the skill patterns automatically

### Integration Task
1. Check for integration skill: `ls .agent/skills/skills/ | grep -i [service]`
2. Read the skill: `cat .agent/skills/skills/[service]/SKILL.md`
3. Ask Claude to follow the skill's guidance

### Security Review
1. Browse security skills: `ls .agent/skills/skills/ | grep -i security`
2. Ask Claude to apply relevant security skills
3. Follow skill recommendations for testing

### Optimization Task
1. Check for performance skills: `ls .agent/skills/skills/ | grep -i performance`
2. Apply optimization patterns from skills
3. Use skill-recommended tools and techniques

## Tips

1. **Start with the index**: `cat .agent/skills/skills_index.json` is searchable
2. **Keywords work best**: Use common terms like "stripe", "test", "deploy", "security"
3. **Trust the skills**: They're battle-tested and production-grade
4. **Combine skills**: Use multiple skills for complex tasks
5. **Update regularly**: `cd .agent/skills && git pull` to get new skills

## SessionStart Hook

The SessionStart hook (`.claude/hooks/session-start.md`) ensures Claude Code:
- Always checks for relevant skills before starting tasks
- Prioritizes using skills over implementing from scratch
- Follows battle-tested patterns and best practices

You don't need to do anything - it works automatically!

## Need Help?

- **Full Documentation**: `.agent/README.md`
- **Getting Started**: `.agent/skills/GETTING_STARTED.md`
- **FAQ**: `.agent/skills/FAQ.md`
- **Skill Anatomy**: `.agent/skills/docs/SKILL_ANATOMY.md`
- **Original Repo**: https://github.com/sickn33/antigravity-awesome-skills
