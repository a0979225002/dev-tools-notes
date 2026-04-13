---
name: codebase-review
description: Full codebase code review using a required plan plus parallel subagents. Defaults to slice-based review for large repos, supports file-by-file coverage and incremental markdown reporting, and scans architecture, type safety, error handling, naming, performance, and maintainability across the whole codebase.
user_invocable: true
---

# Codebase Review

You are performing a full codebase code review. This is NOT a PR diff review.
You are reviewing the entire codebase for quality, consistency, architecture, and maintainability.

## Default Mode

Unless the user explicitly narrows the scope, this skill must:

1. Start with a plan.
2. Use parallel subagents.
3. Prefer disjoint directory slices for ownership on large repos.
4. Produce incremental, reviewable artifacts instead of holding everything until the end.

If the user asks for "逐檔", "全部 class", "整包", "完整報告", "分段", or similar wording, treat that as a request for slice-based file-by-file review with a written report.

## Workflow

### Step 1: Understand the project

Before dispatching agents, quickly identify:
- The project language and framework (`package.json`, `tsconfig.json`, etc.)
- The source directory structure (`src/`, `lib/`, SDK folders, generated-code folders)
- Existing conventions (`CLAUDE.md`, `AGENTS.md`, ESLint config, repo docs)
- Which paths should be excluded from substantive review (generated files, build output, vendor code)

### Step 2: Create a plan first

Always call `update_plan` before substantial review work.
The default plan should contain:

1. Scope and partition the codebase.
2. Dispatch review agents.
3. Consolidate findings batch by batch.
4. Produce the final report and next-step recommendations.

For large repos, partition by directory slice with disjoint ownership.
Example slices:
- `src/app/**`
- `src/features/**`
- `src/shared/**`
- `src/sdk/**`
- `src/tools/**`

Do not wait until every slice finishes before writing anything if the user asked for staged output or a markdown report.

### Step 3: Dispatch parallel review agents

Launch parallel subagents by default.

#### Preferred dispatch mode

**Small repo / focused ask:**
- Use aspect-based agents.

**Large repo / file-by-file ask / whole-codebase ask:**
- Use slice-based agents with disjoint file ownership.
- Each agent should review all relevant aspects within its slice.
- This is the preferred mode when the user wants "一個一個檔案", staged output, or a comprehensive written artifact.

Each agent should:
- Read the relevant source files.
- Review every owned file.
- Report findings with file:line references.
- Categorize each finding as: `BUG`, `RISK`, `STYLE`, `PERF`, or `SUGGESTION`.
- Distinguish between:
  - `Reviewed` = no high-signal issue found.
  - `Findings` = one or more concrete issues.

#### Review lenses each agent must cover inside its ownership

- Architecture & Design Patterns
  - Singleton / Factory / Strategy consistency
  - Dependency direction
  - Module boundaries and separation of concerns
  - Barrel exports exposing only intended public API

- Type Safety & Interfaces
  - `any` / weak typing / unsafe assertions
  - Missing null checks
  - Loose generic constraints
  - Interface vs implementation coupling

- Error Handling & Edge Cases
  - Missing cleanup
  - Silent failures / swallowed errors
  - Boundary validation gaps
  - Resource leaks and stale callbacks

- Naming & Code Style
  - Inconsistent naming
  - Dead code / commented-out blocks
  - Misleading abstractions
  - Overly large classes / functions

- Performance & Security
  - Hot-path inefficiencies
  - Repeated allocations in loops
  - Logging exposure
  - Injection / XSS / unsafe URL handling where relevant

### Step 4: Write incrementally when appropriate

If the user asks for:
- a markdown report,
- staged output,
- file-by-file review,
- or a comprehensive artifact,

then create or update a single markdown report in the repo and append findings slice by slice.

Recommended structure:

```md
# Codebase Review

## Scope
## Review Rules
## Slice Progress
## Slice A
## Slice B
## Slice C
## Final Summary
```

For slice-based reviews, write:
- coverage counts,
- reviewed paths,
- findings per file,
- and a short slice summary.

### Step 5: Consolidate results

After agents complete, consolidate findings into a single report.

Default final structure:

```md
## Codebase Review Report

### Summary
- X files reviewed
- X findings total: N BUG, N RISK, N STYLE, N PERF, N SUGGESTION

### Critical
1. [BUG] file:line — description
2. [RISK] file:line — description

### File-by-File / Slice Findings
- Per-file or per-slice details

### Residual Risks
- What was not fully verified

### Suggested Next Actions
1. Highest-priority fixes
2. Guardrail / test / lint improvements
```

Sort by severity: `BUG > RISK > PERF > STYLE > SUGGESTION`.
Deduplicate overlaps between agents.

## Important

- Do NOT auto-fix anything unless the user explicitly switches from review to implementation.
- Be specific: always include file path and line number for findings.
- Respect project conventions. If repo rules explicitly allow something, do not flag it as a defect by default.
- Skip tests unless they contain real bugs or reveal design problems.
- Skip generated files, node_modules, build output, and vendor code unless the user explicitly asks to include them.
- Keep findings actionable. Prefer "extract X into Y to reduce Z" over vague refactor advice.
- When the user asks for exhaustive coverage, prefer breadth with compact per-file notes over repeatedly re-explaining the same global issue.
- When the repo is large, do not block on one agent. Use parallel ownership and integrate results continuously.
