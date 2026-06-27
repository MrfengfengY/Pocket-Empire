# Houdini to Unity Contract

Use this reference when changing generated data, exports, or Unity import behavior.

## Source and Target

- Houdini workspace: `F:\Art\HoudiniTools`
- Unity project: `F:\unity\2.5D_Scene`
- Current exchange file observed in Houdini: `unity/board_tiles_from_unity_v05.json`

## Rules

- Keep generated data schema stable unless the Unity importer or consumer is updated in the same workflow.
- Preserve coordinate-system assumptions explicitly in code comments or reference notes when adding fields.
- Version exported schemas or filenames when a change is not backward compatible.
- When Unity consumes Houdini output, preserve `.meta` files and avoid direct edits under `Library`, `Temp`, `Obj`, `Logs`, or `UserSettings`.

