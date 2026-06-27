# HoudiniTools Repository Map

## Root

- Path: `F:\Art\HoudiniTools`
- Role: art asset and PCG workspace for Pocket Empire.
- Current Git note: setup found an empty `.git` directory and `git status` failed. Do not assume this workspace has valid Git history until repaired.

## Key Directories

- `hda/`: generated Houdini Digital Assets.
- `hda/backup/`: HDA backups; preserve unless cleanup is explicitly requested.
- `hda/validation/`: validation outputs or validation-related assets.
- `tools/`: source Python builders and validators.
- `unity/`: Unity-facing exchange data.
- `exports/`: generated export artifacts.
- `backup/`: workspace-level backups.

## Observed HDA Families

- `HDA_RiverRegion*`
- `HDA_TerrainRegion_Core*`
- `HDA_TerrainRegion_River*`
- `HDA_TileRegion_Core*`

## Observed Tool Families

- `hda_auto_builder_v*.py`
- `hda_river_region_v*.py`
- `hda_terrain_region_core_v*.py`
- `hda_terrain_region_river_v*.py`
- `hda_tile_region_core_v*.py`
- `validate_hda_*.py`

## Current Unity Exchange File

- `unity/board_tiles_from_unity_v05.json`

