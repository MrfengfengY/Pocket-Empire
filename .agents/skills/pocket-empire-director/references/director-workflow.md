# Pocket Empire Director Workflow

## Agent Roles

- Agent A: requirement partner. Discuss goals, gameplay intent, art direction, constraints, risks, and acceptance criteria with the user.
- Agent B: workflow orchestrator. Convert the approved brief into execution steps, choose project skills, sequence tasks, and manage status.
- Agent C: execution agent. Implement scoped tasks through domain skills such as Houdini, Unity, or Git.
- Agent D: review agent. Review results independently against the acceptance criteria and validation evidence.

Agent A and Agent B can be the same Codex session. Agent C and Agent D may be subagents when available, or explicit internal phases when subagents are not available.

## Phase 1: Requirement Alignment

Ask only the smallest number of clarifying questions needed. Prefer moving forward with stated assumptions when the risk is low.

Capture:

- Goal: what the user wants to achieve.
- Motivation: why it matters to gameplay, art, workflow, or production.
- Scope: allowed projects, directories, and file types.
- Non-goals: what must not be changed.
- Constraints: engine version, HDA versioning, Git boundaries, time, validation limits.
- Acceptance criteria: observable conditions that mean the work is done.

## Phase 2: Solution Brief

Before editing files for substantial tasks, produce:

```text
【方案简报】
目标：
范围：
不做：
关键风险：
验收标准：
需要用户确认的点：
```

If the task is destructive, broad, or likely to affect Unity `ProjectSettings`, existing HDA versions, remotes, large binary assets, or private workflow files, ask for confirmation before proceeding.

## Phase 3: Execution Plan

After approval, produce:

```text
【执行任务单】
任务编号：
执行技能：
输入资料：
允许修改：
禁止修改：
步骤：
验证：
回滚/保护：
预期交付：
```

Keep each task small enough to review. Prefer versioned additions over overwriting existing HDA or generated assets.

## Phase 4: Execution

Route execution through the proper project skill:

- `$pocket-empire-houdini-pcg`: HoudiniTools, HDA, PCG, exports, validation scripts, Unity exchange data.
- `$pocket-empire-unity-scene`: Unity project, C#, scenes, Editor tools, importers, gameplay systems.
- `$pocket-empire-git-sync`: repository boundaries, private workflow sync, Git remotes, branch safety.
- `$pocket-empire-router`: cross-project selection and boundary checks.

Before editing, inspect relevant status and preserve unrelated changes.

## Phase 5: Review

Review against the acceptance criteria, not against the implementation intent.

Check:

- Changed files match the allowed scope.
- Required versioning rules were followed.
- Validation ran, or limitations were reported.
- Unity `.meta` rules were preserved when Unity assets changed.
- Private workflow files were not copied into team repositories.
- Old HDA versions were not overwritten unless explicitly approved.

If review fails, return to Agent B with a concrete fix list.

## Phase 6: User Report

Report in this format:

```text
【进度汇报】
完成：
修改：
验证：
风险：
下一步：
需要你确认：
```

Keep the report concise and decision-oriented.

