# Skills

Agent skills I use or plan to use, and how they fit into the software development lifecycle (SDLC), especially from a platform engineering point of view. Nothing is copied here: every skill links to its source, so you always get the maintained version.

All skills come from [mattpocock/skills](https://github.com/mattpocock/skills) (MIT licence).

## How skills work

A skill is a folder with a `SKILL.md`: a short description and instructions. Some you start yourself by typing a slash command (`/grill-me`). Others the agent loads on its own when the task fits. If you forget which to use, run `/ask-matt`: it routes you to the right skill or flow.

## Install

Pick one method per agent. Installing both gives you every skill twice.

```bash
# GitHub Copilot (CLI and VS Code)
copilot plugin marketplace add mattpocock/skills
copilot plugin install mattpocock-skills@mattpocock

# Claude Code
claude plugin install mattpocock-skills@claude-plugins-official

# Other agents
npx skills@latest add mattpocock/skills -a <agent>
```

Then run [`/setup-matt-pocock-skills`](https://github.com/mattpocock/skills/tree/main/skills/engineering/setup-matt-pocock-skills) once per repository. It configures the issue tracker, triage labels and where docs are saved, which the engineering skills rely on. The upstream [README](https://github.com/mattpocock/skills#installation-30-second-setup) has the current commands.

## The main flow: idea to ship

This is the route most work takes, based on the upstream router [`ask-matt`](https://github.com/mattpocock/skills/tree/main/skills/engineering/ask-matt).

1. **Align.** `/grill-with-docs` interviews you about the idea and records shared terms (`GLOSSARY.md`) and decisions (ADRs).
2. **Answer open questions with code if needed.** `/prototype` builds a throwaway program, with `/handoff` to move between sessions.
3. **Plan.** For multi-session work: `/to-spec`, then `/to-tickets`. For a small change, skip this.
4. **Build.** `/implement` per ticket, or `/implement-spec` for a whole spec in parallel. Both drive `/tdd` and finish with `/code-review`.
5. **Ship.** `/pr` shapes the pull request body.
6. **Improve.** `/retro` suggests changes to the agent's environment, not the code.

Keep steps 1 to 3 in one context window. Start each `/implement` fresh.

## Reference

Links go to each skill's source. The one-line summaries follow the upstream descriptions.

### Engineering

| Skill | Summary |
|---|---|
| [`/ask-matt`](https://github.com/mattpocock/skills/tree/main/skills/engineering/ask-matt) | Router: asks what you are trying to do and points to the right skill. |
| [`/grill-with-docs`](https://github.com/mattpocock/skills/tree/main/skills/engineering/grill-with-docs) | Interview about a plan, building `GLOSSARY.md` and ADRs as you go. |
| [`/domain-modeling`](https://github.com/mattpocock/skills/tree/main/skills/engineering/domain-modeling) | Sharpens a project's terminology and records hard decisions as ADRs. |
| [`/codebase-design`](https://github.com/mattpocock/skills/tree/main/skills/engineering/codebase-design) | Vocabulary for deep modules: much behaviour behind a small interface. |
| [`/improve-codebase-architecture`](https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture) | Surveys a codebase for design improvements and reports the candidates. |
| [`/prototype`](https://github.com/mattpocock/skills/tree/main/skills/engineering/prototype) | Throwaway prototype to answer one design question. |
| [`/research`](https://github.com/mattpocock/skills/tree/main/skills/engineering/research) | A background agent investigates a question and saves a cited Markdown file. |
| [`/wayfinder`](https://github.com/mattpocock/skills/tree/main/skills/engineering/wayfinder) | Plans work too big for one session as a map of decision tickets. |
| [`/to-spec`](https://github.com/mattpocock/skills/tree/main/skills/engineering/to-spec) | Turns the conversation into a spec on the issue tracker. |
| [`/to-tickets`](https://github.com/mattpocock/skills/tree/main/skills/engineering/to-tickets) | Splits a plan into small tickets that declare what blocks what. |
| [`/implement`](https://github.com/mattpocock/skills/tree/main/skills/engineering/implement) | Builds a spec or set of tickets using `/tdd`, closing with `/code-review`. |
| [`/implement-spec`](https://github.com/mattpocock/skills/tree/main/skills/engineering/implement-spec) | Implements a whole spec on one branch, with subagents working tickets in parallel. |
| [`/tdd`](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd) | Red-green-refactor, one small slice at a time. |
| [`/diagnosing-bugs`](https://github.com/mattpocock/skills/tree/main/skills/engineering/diagnosing-bugs) | Gated loop for hard bugs: reproduce, minimise, hypothesise, instrument, fix, add a regression test. |
| [`/code-review`](https://github.com/mattpocock/skills/tree/main/skills/engineering/code-review) | Reviews a diff for repo standards and for fidelity to the spec. |
| [`/pr`](https://github.com/mattpocock/skills/tree/main/skills/engineering/pr) | Shape of a good PR body: summary, before/after evidence, risk call. |
| [`/triage`](https://github.com/mattpocock/skills/tree/main/skills/engineering/triage) | Moves incoming issues through triage states into agent-ready briefs. |
| [`/wizard`](https://github.com/mattpocock/skills/tree/main/skills/engineering/wizard) | Generates an interactive bash script for steps only a human can do (credentials, dashboards, cutovers). |
| [`/retro`](https://github.com/mattpocock/skills/tree/main/skills/engineering/retro) | After a session, suggests improvements to the agent's environment. |
| [`/setup-matt-pocock-skills`](https://github.com/mattpocock/skills/tree/main/skills/engineering/setup-matt-pocock-skills) | One-time per-repo setup for the skills above. |

### Productivity

| Skill | Summary |
|---|---|
| [`/grill-me`](https://github.com/mattpocock/skills/tree/main/skills/productivity/grill-me) | The same interview without a repo: nothing is saved. |
| [`/grilling`](https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling) | The interview primitive that the other grill skills are built on. |
| [`/handoff`](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff) | Summarises a conversation so another agent, session or colleague can continue. |
| [`/to-questionnaire`](https://github.com/mattpocock/skills/tree/main/skills/productivity/to-questionnaire) | Turns a decision you can't make alone into a questionnaire for the right person. |
| [`/wait-what`](https://github.com/mattpocock/skills/tree/main/skills/productivity/wait-what) | Re-explains the last message in plain English when it didn't land. |
| [`/teach`](https://github.com/mattpocock/skills/tree/main/skills/productivity/teach) | Teaches a new concept over several sessions in the current folder. |
| [`/writing-for-agents`](https://github.com/mattpocock/skills/tree/main/skills/productivity/writing-for-agents) | How to write skills, `AGENTS.md` and other documents that agents read. |

### Misc (narrow use)

| Skill | Summary |
|---|---|
| [`git-guardrails-claude-code`](https://github.com/mattpocock/skills/tree/main/skills/misc/git-guardrails-claude-code) | Claude Code hooks that block dangerous git commands (push, `reset --hard`, `clean`, `branch -D`). |
| [`migrate-to-shoehorn`](https://github.com/mattpocock/skills/tree/main/skills/misc/migrate-to-shoehorn) | TypeScript tests: replaces `as` assertions with `@total-typescript/shoehorn`. |
| [`scaffold-exercises`](https://github.com/mattpocock/skills/tree/main/skills/misc/scaffold-exercises) | Creates exercise folder structures for courses. |

### In progress upstream (may change)

[`software-factory`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/software-factory), [`claude-handoff`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/claude-handoff), [`ea`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/ea), [`loop-me`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/loop-me), [`perfect-docs`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/perfect-docs), [`setup-ts-deep-modules`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/setup-ts-deep-modules), [`writing-beats`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/writing-beats), [`writing-fragments`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/writing-fragments), [`writing-shape`](https://github.com/mattpocock/skills/tree/main/skills/in-progress/writing-shape).

`software-factory` is the one to watch for AI software factories: shared language for the tasks a factory runs and the services it plugs into.

## Cloud and infrastructure skills

Official skills from the vendors, separate from the collection above. Read a skill's instructions before installing it.

| Area | Source | What it gives you | Install |
|---|---|---|---|
| Terraform | [`hashicorp/agent-skills`](https://github.com/hashicorp/agent-skills) (MPL-2.0) | 16 Terraform skills, plus 4 for Packer. Bundled as plugins. | `npx skills add hashicorp/agent-skills`, or in Claude Code `claude plugin marketplace add hashicorp/agent-skills` then `claude plugin install terraform@hashicorp` |
| Azure | [`MicrosoftDocs/Agent-Skills`](https://github.com/MicrosoftDocs/Agent-Skills) (CC-BY-4.0) | One skill per Azure service (monitor, API Management, migrate and many more), based on Microsoft Learn docs. | Claude Code: `/plugin marketplace add MicrosoftDocs/agent-skills`, then `/plugin install azure-agent-skills@microsoft-agent-skills`. VS Code and Codex also support it as a plugin. |
| AWS | [Agent Toolkit for AWS](https://github.com/aws/agent-toolkit-for-aws) (Apache-2.0) | Over 40 evaluated skills (infrastructure as code, containers, serverless, storage, analytics, AI), a managed AWS MCP server with IAM guardrails, and plugins that bundle both: `aws-core`, `aws-data-analytics`, `aws-agents`. | Claude Code: `/plugin install aws-core@anthropic-plugin-directory`. See the [quick start](https://docs.aws.amazon.com/agent-toolkit/latest/userguide/quick-start.html) for other agents. |

The Agent Toolkit for AWS ([announcement](https://aws.amazon.com/about-aws/whats-new/2026/05/agent-toolkit/)) is the successor to the older `awslabs` MCP servers, plugins and skills, so I use it instead of `awslabs/agent-plugins`. It is free; you pay only for the AWS resources your agents use. The managed MCP server is available in US East (N. Virginia) and Europe (Frankfurt) only.

Each repository's README lists the install steps for other agents, such as Copilot and Codex. There is no official Kubernetes or GCP skills collection that I could find.

### Kubernetes and platform tooling (community)

Not skills, but tools in the same space, from [Viktor Farcic](https://github.com/vfarcic) (Developer Advocate at Upbound). I only read the `dot-ai` README, not the code.

| Project | What it is | Status |
|---|---|---|
| [`dot-ai`](https://github.com/vfarcic/dot-ai) | The DevOps AI Toolkit. Gives AI assistants natural-language access to Kubernetes through MCP or a CLI: cluster queries, deployment recommendations, remediation and root cause analysis, policy and pattern management, semantic search over docs. | MIT, beta, 340 stars, active |
| [`dot-ai-stack`](https://github.com/vfarcic/dot-ai-stack) | Helm chart that installs the whole stack: MCP server, controller and UI. The recommended way to set it up. | MIT |
| [`dot-ai-controller`](https://github.com/vfarcic/dot-ai-controller) | Kubernetes controller that watches events and triggers AI remediation through `dot-ai`. | MIT |
| [`dot-agent-deck`](https://github.com/vfarcic/dot-agent-deck) | Desktop and terminal app to run Claude Code, Codex, OpenCode and other agents in parallel and orchestrate their work. | MIT, 146 stars, active |
| [Crossplane repos](https://github.com/vfarcic?tab=repositories&q=crossplane) | Tutorials and examples for building platforms with Crossplane (KCL, Nushell). | Mostly older |

`dot-ai` separates cluster output from operator instructions to guard against prompt injection from cluster content. Read how it works before pointing it at a production cluster. Docs: [devopstoolkit.ai](https://devopstoolkit.ai/docs/ai-engine/).

## Using them across the SDLC

| Phase | Skills | How to use them |
|---|---|---|
| Discover | `/research`, `/to-questionnaire`, `/grill-me` | Delegate reading to a background agent; send a questionnaire to the person who owns an answer; stress-test a plan before writing anything. |
| Design | `/grill-with-docs`, `/domain-modeling`, `/codebase-design`, `/prototype` | Agree terms and record decisions as ADRs. Use a prototype when a question needs something runnable. |
| Plan | `/to-spec`, `/to-tickets`, `/wayfinder` | Specs and small tickets for normal work. `/wayfinder` for work that spans many sessions. |
| Build | `/implement`, `/implement-spec`, `/tdd` | Tests first, one slice at a time. Use `/implement-spec` when tickets can run in parallel. |
| Review | `/code-review`, `/pr` | Check the diff against repo standards and the spec, then write a PR that shows evidence and risk. |
| Operate | `/diagnosing-bugs`, `/triage`, `/wizard` | Debug with a fast feedback loop, process incoming issues, script manual runbook steps. |
| Improve | `/retro`, `/improve-codebase-architecture`, `/handoff` | Fix the agent's environment, survey the design every few days, carry context between sessions. |

## From a platform engineer's perspective

These are my suggestions for infrastructure work. The upstream skills are written with application code in mind, so adapt them.

- **Platform decisions.** Use `/grill-with-docs` before choosing tools or designing a platform capability. The ADRs it writes become a decision record for your teams.
- **Tool evaluations.** Run `/research` in the background on a candidate (for example a GitOps controller or a scanner) and get a cited summary of its docs and limits.
- **Module and API design.** `/codebase-design` applies to Terraform modules, Helm charts and internal CLIs: a small interface hiding a lot of behaviour. Run `/improve-codebase-architecture` on your infrastructure repositories now and then.
- **Infrastructure changes.** `/tdd` works with whatever fast checks you have: `terraform validate`, `terraform test`, `kustomize build`, `trivy config`, or a throwaway `kind` cluster. A tight, automatic check is what the agent needs to know it is right.
- **Large migrations.** Cluster upgrades, cloud moves or a new CI system are the `/wayfinder` case: map the decisions first, then `/to-spec` and `/to-tickets`.
- **Incidents and flaky pipelines.** `/diagnosing-bugs` forces a reproducible loop before any fix, which suits intermittent CI failures and misbehaving controllers.
- **Platform requests.** `/triage` turns raw requests from development teams into agent-ready briefs. `/to-questionnaire` gets missing facts from the requesting team.
- **Manual steps.** `/wizard` fits provisioning, secrets setup and cutovers: it turns a runbook into a script that opens each page and stores each value.
- **Review and release.** `/code-review` against written standards, and `/pr` with a one-way or two-way door call, matter most for changes with a large blast radius.
- **AI software factories.** Use `/implement-spec` for parallel agent work, `/retro` and `/writing-for-agents` to tune what agents see (`AGENTS.md`, checks, navigation), and follow `software-factory` as it matures.
- **Safety.** If you use Claude Code, `git-guardrails-claude-code` blocks destructive git commands. Keep humans on production access: skills help you plan and build, but apply and deploy steps stay yours.
