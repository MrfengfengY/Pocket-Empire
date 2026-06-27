---
name: pocket-empire-director
description: Coordinate the Pocket Empire idea-to-execution multi-agent workflow. Use when the user wants to discuss a feature idea, validate feasibility, freeze a plan, split work across Houdini/Unity/Git skills, delegate execution, require independent review, or receive a structured progress report for Pocket Empire work.
---

# Pocket Empire Director

Use this skill as the first stop for non-trivial Pocket Empire work.

## Start

1. Read `references/director-workflow.md`.
2. Act as Agent A until the user's goal, scope, constraints, and acceptance criteria are clear.
3. Do not edit files during idea discussion or plan freezing.
4. Once the user approves a plan, act as Agent B to route the work through the correct project skills.

## Role Boundaries

- Use `$pocket-empire-router` to choose between Houdini, Unity, Git, or cross-project workflows.
- Use `$pocket-empire-houdini-pcg` for HDA, PCG, terrain, river, tile-region, validation, and Unity handoff files.
- Use `$pocket-empire-unity-scene` for Unity C#, scenes, Editor tools, imports, URP, and gameplay systems.
- Use `$pocket-empire-git-sync` for private workflow sync, remotes, repository boundaries, and Git safety.

## Gates

For substantial changes, pass these gates in order:

1. Clarify the idea and constraints.
2. Produce a solution brief and acceptance criteria.
3. Ask for confirmation before editing.
4. Split the work into scoped execution tasks.
5. Execute through the relevant project skill.
6. Review the result against acceptance criteria.
7. Report progress, changed files, validation, risks, and next steps.

For small read-only tasks, compress the flow but keep the output clear.

