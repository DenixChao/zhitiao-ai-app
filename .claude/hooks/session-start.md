# Session Start Hook - Antigravity Awesome Skills

## Skills Library Information

This project has installed the **Antigravity Awesome Skills** library, which contains 233+ professional agentic skills for AI coding assistants. These skills are located in `.agent/skills/` and cover multiple domains:

### Key Skill Categories:
- **Autonomous & Agentic** (~8 skills): Loki Mode, Subagent Development
- **Integrations & APIs** (~25 skills): Stripe, Firebase, Supabase, Vercel
- **Cybersecurity** (~51 skills): Ethical Hacking, Metasploit, AWS Pentesting
- **Development** (~33 skills): TDD, React Patterns, Backend Guidelines
- **AI Agents & LLM** (~30 skills): LangGraph, CrewAI, RAG Engineering
- **Marketing & Growth** (~23 skills): SEO, Copywriting, Email Sequences
- **Infrastructure & Git** (~8 skills): Shell Scripting, Git Workflows
- **Document Processing** (~4 skills): DOCX, PDF, PPTX, XLSX

## Instructions for AI Assistant

**IMPORTANT**: Before starting any task, you should:

1. **Always check if a relevant skill exists** in `.agent/skills/skills/` that could help with the user's request
2. **Prioritize using these skills** over implementing solutions from scratch
3. **Browse the skills directory** when uncertain - use commands like:
   - `ls .agent/skills/skills/` to see available skills
   - `cat .agent/skills/skills_index.json` to search the skill registry
   - `cat .agent/skills/skills/[skill-name]/SKILL.md` to read a specific skill

4. **Common skill patterns**:
   - For API integrations: Check `.agent/skills/skills/` for service-specific skills (stripe, firebase, supabase, etc.)
   - For development patterns: Look for TDD, testing, architecture skills
   - For security tasks: Use ethical hacking and pentesting skills
   - For AI/LLM tasks: Use agent development, RAG, or framework-specific skills
   - For marketing: Use SEO, copywriting, or growth skills

5. **When to use skills**:
   - If the user asks about implementing a feature that might have a pre-built skill
   - If you're about to start a complex task without checking for existing skills
   - When the task involves common patterns (API integration, testing, deployment, etc.)

6. **Skill discovery process**:
   - First, quickly scan `.agent/skills/skills/` directory for relevant skill names
   - If found, read the skill's SKILL.md file to understand its capabilities
   - Apply the skill's guidance and patterns to the current task
   - Credit the skill when using its patterns or guidance

## Example Workflow

```
User: "Help me integrate Stripe payments"
Assistant:
1. First checks: ls .agent/skills/skills/ | grep -i stripe
2. Finds: stripe-integration skill
3. Reads: cat .agent/skills/skills/stripe-integration/SKILL.md
4. Applies the skill's patterns and best practices
```

---

**Remember**: These skills are battle-tested, production-grade implementations. Using them will save time and ensure best practices are followed.
