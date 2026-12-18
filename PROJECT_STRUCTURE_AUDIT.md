# ZombieGarden – Project Structure Audit

## Current project snapshot

This audit is based on the uploaded ZIP. It describes files that were present in that archive; it does not claim that every feature has been runtime-tested.

### Existing systems and files

- Player: `scenes/player.gd`, `scenes/player.tscn`
- World scene: `scenes/world.tscn`
- Building: `scenes/building_system.gd`
- Inventory data/manager/UI: `inventory_data.gd`, `inventory_manager.gd`, `inventory_ui.gd`
- Hotbar: `hotbar_system.gd`, `scenes/hotbar_ui.gd`, `scenes/hotbar_ui.tscn`
- Item definitions: `item_database.gd`
- Inventory slot scene/component: `scenes/inventory_slot.gd`, `scenes/inventory_slot.tscn`
- World generation: `scenes/island_generator.gd`, `biome_generator.gd`, `vegetation_generator.gd`, `grass_generator.gd`, `rock_generator.gd`
- World obstacle registry: `world_obstacle_registry.gd`
- Small test scripts: `test_item_database.gd`, `test_inventory_data.gd`, `test_hotbar_system.gd`

### Current configuration observations

- Godot project uses Godot 4.8 feature metadata.
- `InventoryManager` is configured as an autoload.
- `project.godot` does not currently declare a `run/main_scene` entry. This may be intentional if the project is launched manually from the editor; confirm before changing it.
- Many scripts are currently at the project root while some gameplay scripts/scenes are under `scenes/`.
- `.godot/` is generated editor/cache data and has been excluded from this GitHub-ready copy.

## Architecture rules to preserve

1. Inventory and Hotbar remain independent storage containers.
2. Hotbar has 9 slots and must not automatically mirror Inventory slots 1–9.
3. Moving/assigning items between Inventory and Hotbar must remain explicit.
4. Keep existing scene/script behavior intact while restructuring paths.
5. Prefer shared UI components and a central UI manager, but do not couple UI code to gameplay data ownership.

## Recommended target organization (proposal, not yet applied)

```text
Core/
Player/
Systems/
  Inventory/
  Items/
  Building/
  Crafting/
  Farming/
World/
  Generators/
  Environment/
Enemies/
UI/
  Core/
  Components/
  HUD/
  Inventory/
  Menus/
Tests/
Scenes/
Assets/
```

File relocation should be performed in small batches with every `res://` reference updated and then opened in Godot for validation. No source scripts or scene paths have been relocated in this preparation step.
