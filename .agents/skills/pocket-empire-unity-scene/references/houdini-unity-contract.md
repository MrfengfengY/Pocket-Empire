# Unity View of the Houdini Contract

Use this reference when Unity code consumes Houdini output or when C# changes affect procedural tiles.

## Inputs

- Houdini workspace: `F:\Art\HoudiniTools`
- Current Houdini exchange file: `F:\Art\HoudiniTools\unity\board_tiles_from_unity_v05.json`
- Unity project: `F:\unity\2.5D_Scene`

## Rules

- Keep generated schema and Unity consumer code in lockstep.
- Preserve Unity `.meta` files when importing generated assets.
- Avoid storing private workflow files in `Assets`, `Packages`, `ProjectSettings`, or `Tools`.
- Prefer adding importer or validation code under `Assets/Editor` when the functionality is editor-only.

