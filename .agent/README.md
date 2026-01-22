# Antigravity Awesome Skills - Installation Guide

## Overview

This directory contains the **Antigravity Awesome Skills** library - a comprehensive collection of 233+ professional agentic skills for AI coding assistants like Claude Code.

## Installation

The skills have been installed in this project at:
```
.agent/skills/
```

## What's Included

### Skill Categories (233+ total):
- **Autonomous & Agentic** (~8 skills): Loki Mode, Subagent Development
- **Integrations & APIs** (~25 skills): Stripe, Firebase, Supabase, Vercel, and more
- **Cybersecurity** (~51 skills): Ethical Hacking, Metasploit, AWS Pentesting
- **Development** (~33 skills): TDD, React Patterns, Backend Guidelines
- **AI Agents & LLM** (~30 skills): LangGraph, CrewAI, RAG Engineering
- **Marketing & Growth** (~23 skills): SEO, Copywriting, Email Sequences
- **Infrastructure & Git** (~8 skills): Shell Scripting, Git Workflows
- **Document Processing** (~4 skills): DOCX, PDF, PPTX, XLSX

## How to Use

### 1. Browse Available Skills
```bash
# List all skills
ls .agent/skills/skills/

# Search for specific skills
ls .agent/skills/skills/ | grep -i [keyword]

# View skill index
cat .agent/skills/skills_index.json
```

### 2. Read a Skill
Each skill has a `SKILL.md` file with instructions:
```bash
cat .agent/skills/skills/[skill-name]/SKILL.md
```

### 3. Apply Skills in Claude Code
When working with Claude Code, the AI assistant will automatically:
- Check for relevant skills before starting tasks
- Use skill patterns and best practices
- Apply battle-tested implementations

### 4. Manual Skill Invocation
You can explicitly ask Claude Code to use a skill:
```
"Use the stripe-integration skill to help me set up payments"
"Apply the TDD skill patterns to this feature"
"Check if there's a skill for deploying to Vercel"
```

## Session Start Hook

A session start hook has been configured at `.claude/hooks/session-start.md` that ensures Claude Code:
1. Always checks for relevant skills before starting tasks
2. Prioritizes using skills over implementing from scratch
3. Follows battle-tested patterns and best practices

## Updating Skills

To update the skills library:
```bash
cd .agent/skills
git pull origin main
```

## Resources

- **Original Repository**: https://github.com/sickn33/antigravity-awesome-skills
- **Getting Started Guide**: `.agent/skills/GETTING_STARTED.md`
- **FAQ**: `.agent/skills/FAQ.md`
- **Contributing**: `.agent/skills/CONTRIBUTING.md`
- **Skill Anatomy Guide**: `.agent/skills/docs/SKILL_ANATOMY.md`

## Examples

### Example 1: API Integration
```
User: "Integrate Firebase authentication"
Claude:
1. Checks .agent/skills/skills/ for firebase-related skills
2. Finds firebase-integration skill
3. Applies its patterns and configuration
```

### Example 2: Testing Strategy
```
User: "Set up TDD for this feature"
Claude:
1. Finds tdd skill in .agent/skills/skills/
2. Applies TDD patterns and testing structure
3. Implements following best practices
```

### Example 3: Security Audit
```
User: "Review security of my API endpoints"
Claude:
1. Checks for security-related skills
2. Applies api-security and ethical-hacking skills
3. Performs comprehensive security review
```

## Benefits

- **Time Savings**: Pre-built patterns for common tasks
- **Best Practices**: Battle-tested, production-grade implementations
- **Consistency**: Standardized approaches across projects
- **Learning**: Each skill documents industry best practices
- **Cross-platform**: Works with Claude Code, Cursor, Copilot, and more

## Support

For issues or questions about specific skills, refer to:
- Skill-specific documentation in each skill's directory
- The FAQ at `.agent/skills/FAQ.md`
- Original repository issues: https://github.com/sickn33/antigravity-awesome-skills/issues
