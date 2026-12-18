# ZOMBIE GARDEN - PROJECT ANALYSIS REPORT

Generated automatically by ZombieGarden Developer Tools.

## 1. PROJECT INFORMATION

- Engine: Godot 4.8.0
- Project path: `res://`
- Total files: 59
- Total size: 148.06 KB
- Text files: 58
- Non-text files: 1

## 2. FILE CATEGORY SUMMARY

- Scripts: 23
- Scenes: 8
- Resources: 0
- Textures: 1
- Audio: 0
- 3D Models: 0
- Materials: 0
- Shaders: 0
- Fonts: 0
- Data: 26
- Documents: 1
- Archives: 0
- Other: 0

## 3. PROJECT FILE STRUCTURE

- `res://PROJECT_STRUCTURE_AUDIT.md` — Documents — 2.37 KB
- `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd` — Scripts — 28.28 KB
- `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd.uid` — Data — 20 B
- `res://addons/zombiegarden_developer_tools/modules/project_scanner_backup.gd` — Scripts — 21.11 KB
- `res://addons/zombiegarden_developer_tools/modules/project_scanner_backup.gd.uid` — Data — 20 B
- `res://addons/zombiegarden_developer_tools/plugin.cfg` — Data — 160 B
- `res://addons/zombiegarden_developer_tools/plugin.gd` — Scripts — 1.37 KB
- `res://addons/zombiegarden_developer_tools/plugin.gd.uid` — Data — 20 B
- `res://biome_generator.gd` — Scripts — 3.35 KB
- `res://biome_generator.gd.uid` — Data — 20 B
- `res://developer_tools/TestGeneratedScene.tscn` — Scenes — 306 B
- `res://developer_tools/TestGeneratedUI.tscn` — Scenes — 1.11 KB
- `res://developer_tools/TestInspectorScene.tscn` — Scenes — 545 B
- `res://developer_tools/editor/developer_tools.gd` — Scripts — 2.75 KB
- `res://developer_tools/editor/developer_tools.gd.uid` — Data — 19 B
- `res://grass_generator.gd` — Scripts — 5.67 KB
- `res://grass_generator.gd.uid` — Data — 20 B
- `res://hotbar_system.gd` — Scripts — 1.11 KB
- `res://hotbar_system.gd.uid` — Data — 20 B
- `res://icon.svg` — Textures — 995 B
- `res://icon.svg.import` — Data — 1.09 KB
- `res://inventory_data.gd` — Scripts — 3.92 KB
- `res://inventory_data.gd.uid` — Data — 20 B
- `res://inventory_manager.gd` — Scripts — 4.89 KB
- `res://inventory_manager.gd.uid` — Data — 19 B
- `res://inventory_ui.gd` — Scripts — 12.75 KB
- `res://inventory_ui.gd.uid` — Data — 20 B
- `res://item_database.gd` — Scripts — 1.12 KB
- `res://item_database.gd.uid` — Data — 20 B
- `res://project.godot` — Data — 880 B
- `res://rock_generator.gd` — Scripts — 5.16 KB
- `res://rock_generator.gd.uid` — Data — 19 B
- `res://scenes/building_system.gd` — Scripts — 6.21 KB
- `res://scenes/building_system.gd.uid` — Data — 19 B
- `res://scenes/hotbar_ui.gd` — Scripts — 5.56 KB
- `res://scenes/hotbar_ui.gd.uid` — Data — 19 B
- `res://scenes/hotbar_ui.tscn` — Scenes — 242 B
- `res://scenes/inventory_slot.gd` — Scripts — 2.32 KB
- `res://scenes/inventory_slot.gd.uid` — Data — 20 B
- `res://scenes/inventory_slot.tscn` — Scenes — 1.51 KB
- `res://scenes/inventory_ui.tscn` — Scenes — 241 B
- `res://scenes/island_generator.gd` — Scripts — 8.22 KB
- `res://scenes/island_generator.gd.uid` — Data — 20 B
- `res://scenes/island_generator_backup.gd` — Scripts — 3.54 KB
- `res://scenes/island_generator_backup.gd.uid` — Data — 19 B
- `res://scenes/player.gd` — Scripts — 5.17 KB
- `res://scenes/player.gd.uid` — Data — 20 B
- `res://scenes/player.tscn` — Scenes — 1.03 KB
- `res://scenes/world.tscn` — Scenes — 2.61 KB
- `res://test_hotbar_system.gd` — Scripts — 1.14 KB
- `res://test_hotbar_system.gd.uid` — Data — 19 B
- `res://test_inventory_data.gd` — Scripts — 987 B
- `res://test_inventory_data.gd.uid` — Data — 20 B
- `res://test_item_database.gd` — Scripts — 515 B
- `res://test_item_database.gd.uid` — Data — 20 B
- `res://vegetation_generator.gd` — Scripts — 7.97 KB
- `res://vegetation_generator.gd.uid` — Data — 18 B
- `res://world_obstacle_registry.gd` — Scripts — 1.56 KB
- `res://world_obstacle_registry.gd.uid` — Data — 19 B

## 4. RESOURCE DETAILS

### res://icon.svg

- Category: Textures
- Extension: svg
- Size: 995 B
- Resource type: `CompressedTexture2D`

## 5. PROJECT CONFIGURATION

### Main Scene

- Not configured

### Autoload

- **InventoryManager**: `*uid://0a0xgjtj8f44`

## 6. SCRIPT ANALYSIS

### res://addons/zombiegarden_developer_tools/modules/project_scanner.gd

- Script type: **Plugin**
- Extends: `RefCounted`
- Signals: []
- Export variables: []
- Detected functions: 35

#### Function List

- `scan_project()` — line 67
- `save_report()` — line 108
- `scan_directory()` — line 131
- `analyze_project_files()` — line 161
- `analyze_text_file()` — line 182
- `record_unreadable_file()` — line 208
- `load_autoload_registry()` — line 219
- `analyze_script()` — line 243
- `classify_script()` — line 299
- `analyze_script_references()` — line 328
- `analyze_script_functions()` — line 345
- `resolve_cross_script_relationships()` — line 421
- `add_script_relationship()` — line 505
- `analyze_scene()` — line 530
- `finalize_scene_node()` — line 614
- `extract_attribute()` — line 640
- `analyze_references()` — line 662
- `register_reference()` — line 688
- `check_duplicate_classes()` — line 709
- `generate_report()` — line 728
- `append_project_information()` — line 755
- `append_category_summary()` — line 765
- `append_project_structure()` — line 779
- `append_resource_details()` — line 792
- `append_project_configuration()` — line 813
- `append_system_analysis()` — line 844
- `append_cross_script_analysis()` — line 887
- `append_scene_analysis()` — line 959
- `append_dependency_analysis()` — line 994
- `append_error_analysis()` — line 1008
- `append_source_contents()` — line 1034
- `append_unreadable_files()` — line 1073
- `append_scan_summary()` — line 1086
- `get_file_category()` — line 1111
- `format_size()` — line 1121

#### Resolved Calls Within This Script

- `scan_project()` → `scan_directory()` — line 96
- `scan_project()` → `load_autoload_registry()` — line 99
- `scan_project()` → `analyze_project_files()` — line 100
- `scan_project()` → `resolve_cross_script_relationships()` — line 101
- `scan_project()` → `check_duplicate_classes()` — line 102
- `scan_project()` → `generate_report()` — line 104
- `scan_project()` → `save_report()` — line 105
- `scan_directory()` → `scan_directory()` — line 151
- `analyze_project_files()` → `get_file_category()` — line 166
- `analyze_project_files()` → `analyze_text_file()` — line 177
- `analyze_project_files()` → `check_duplicate_classes()` — line 179
- `analyze_text_file()` → `record_unreadable_file()` — line 186
- `analyze_text_file()` → `record_unreadable_file()` — line 194
- `analyze_text_file()` → `analyze_script()` — line 200
- `analyze_text_file()` → `analyze_scene()` — line 203
- `analyze_text_file()` → `analyze_references()` — line 205
- `analyze_script()` → `classify_script()` — line 255
- `analyze_script()` → `analyze_script_references()` — line 292
- `analyze_script()` → `analyze_script_functions()` — line 293
- `resolve_cross_script_relationships()` → `add_script_relationship()` — line 436
- `resolve_cross_script_relationships()` → `add_script_relationship()` — line 498
- `analyze_scene()` → `extract_attribute()` — line 540
- `analyze_scene()` → `extract_attribute()` — line 541
- `analyze_scene()` → `extract_attribute()` — line 542
- `analyze_scene()` → `finalize_scene_node()` — line 555
- `analyze_scene()` → `extract_attribute()` — line 559
- `analyze_scene()` → `extract_attribute()` — line 560
- `analyze_scene()` → `extract_attribute()` — line 561
- `analyze_scene()` → `finalize_scene_node()` — line 605
- `analyze_references()` → `register_reference()` — line 670
- `analyze_references()` → `register_reference()` — line 681
- `generate_report()` → `append_project_information()` — line 740
- `generate_report()` → `append_category_summary()` — line 741
- `generate_report()` → `append_project_structure()` — line 742
- `generate_report()` → `append_resource_details()` — line 743
- `generate_report()` → `append_project_configuration()` — line 744
- `generate_report()` → `append_system_analysis()` — line 745
- `generate_report()` → `append_cross_script_analysis()` — line 746
- `generate_report()` → `append_scene_analysis()` — line 747
- `generate_report()` → `append_dependency_analysis()` — line 748
- `generate_report()` → `append_error_analysis()` — line 749
- `generate_report()` → `append_source_contents()` — line 750
- `generate_report()` → `append_unreadable_files()` — line 751
- `generate_report()` → `append_scan_summary()` — line 752
- `append_project_information()` → `format_size()` — line 760
- `append_project_structure()` → `get_file_category()` — line 785
- `append_project_structure()` → `format_size()` — line 786
- `append_resource_details()` → `get_file_category()` — line 807
- `append_resource_details()` → `format_size()` — line 809
- `append_source_contents()` → `record_unreadable_file()` — line 1044
- `append_source_contents()` → `record_unreadable_file()` — line 1052
- `append_source_contents()` → `get_file_category()` — line 1056
- `append_source_contents()` → `format_size()` — line 1057
- `append_scan_summary()` → `format_size()` — line 1092

### res://addons/zombiegarden_developer_tools/modules/project_scanner_backup.gd

- Script type: **Backup**
- Extends: `RefCounted`
- Signals: []
- Export variables: []
- Detected functions: 29

#### Function List

- `scan_project()` — line 54
- `save_report()` — line 84
- `scan_directory()` — line 108
- `analyze_project_files()` — line 138
- `analyze_text_file()` — line 161
- `record_unreadable_file()` — line 187
- `analyze_script()` — line 194
- `analyze_script_functions()` — line 244
- `analyze_scene()` — line 312
- `finalize_scene_node()` — line 404
- `extract_attribute()` — line 430
- `analyze_references()` — line 452
- `register_reference()` — line 477
- `check_duplicate_classes()` — line 498
- `generate_report()` — line 515
- `append_project_information()` — line 541
- `append_category_summary()` — line 551
- `append_project_structure()` — line 565
- `append_resource_details()` — line 578
- `append_project_configuration()` — line 599
- `append_system_analysis()` — line 630
- `append_scene_analysis()` — line 680
- `append_dependency_analysis()` — line 715
- `append_error_analysis()` — line 729
- `append_source_contents()` — line 755
- `append_unreadable_files()` — line 794
- `append_scan_summary()` — line 807
- `get_file_category()` — line 827
- `format_size()` — line 837

#### Resolved Calls Within This Script

- `scan_project()` → `scan_directory()` — line 76
- `scan_project()` → `analyze_project_files()` — line 79
- `scan_project()` → `generate_report()` — line 80
- `scan_project()` → `save_report()` — line 81
- `scan_directory()` → `scan_directory()` — line 128
- `analyze_project_files()` → `get_file_category()` — line 143
- `analyze_project_files()` → `analyze_text_file()` — line 156
- `analyze_project_files()` → `check_duplicate_classes()` — line 158
- `analyze_text_file()` → `record_unreadable_file()` — line 165
- `analyze_text_file()` → `record_unreadable_file()` — line 173
- `analyze_text_file()` → `analyze_script()` — line 179
- `analyze_text_file()` → `analyze_scene()` — line 182
- `analyze_text_file()` → `analyze_references()` — line 184
- `analyze_script()` → `analyze_script_functions()` — line 240
- `analyze_scene()` → `extract_attribute()` — line 322
- `analyze_scene()` → `extract_attribute()` — line 323
- `analyze_scene()` → `extract_attribute()` — line 324
- `analyze_scene()` → `finalize_scene_node()` — line 337
- `analyze_scene()` → `extract_attribute()` — line 345
- `analyze_scene()` → `extract_attribute()` — line 346
- `analyze_scene()` → `extract_attribute()` — line 347
- `analyze_scene()` → `finalize_scene_node()` — line 391
- `analyze_references()` → `register_reference()` — line 459
- `analyze_references()` → `register_reference()` — line 470
- `generate_report()` → `append_project_information()` — line 527
- `generate_report()` → `append_category_summary()` — line 528
- `generate_report()` → `append_project_structure()` — line 529
- `generate_report()` → `append_resource_details()` — line 530
- `generate_report()` → `append_project_configuration()` — line 531
- `generate_report()` → `append_system_analysis()` — line 532
- `generate_report()` → `append_scene_analysis()` — line 533
- `generate_report()` → `append_dependency_analysis()` — line 534
- `generate_report()` → `append_error_analysis()` — line 535
- `generate_report()` → `append_source_contents()` — line 536
- `generate_report()` → `append_unreadable_files()` — line 537
- `generate_report()` → `append_scan_summary()` — line 538
- `append_project_information()` → `format_size()` — line 546
- `append_project_structure()` → `get_file_category()` — line 571
- `append_project_structure()` → `format_size()` — line 572
- `append_resource_details()` → `get_file_category()` — line 593
- `append_resource_details()` → `format_size()` — line 595
- `append_source_contents()` → `record_unreadable_file()` — line 765
- `append_source_contents()` → `record_unreadable_file()` — line 773
- `append_source_contents()` → `get_file_category()` — line 777
- `append_source_contents()` → `format_size()` — line 778
- `append_scan_summary()` → `format_size()` — line 812

### res://addons/zombiegarden_developer_tools/plugin.gd

- Script type: **Plugin**
- Extends: `EditorPlugin`
- Signals: []
- Export variables: []
- Detected functions: 5

#### Function List

- `_enter_tree()` — line 12
- `_exit_tree()` — line 16
- `_create_tools_panel()` — line 23
- `_create_button()` — line 44
- `_on_scan_project_pressed()` — line 58

#### Resolved Calls Within This Script

- `_enter_tree()` → `_create_tools_panel()` — line 13
- `_create_tools_panel()` → `_create_button()` — line 35
- `_create_tools_panel()` → `_create_button()` — line 36
- `_create_tools_panel()` → `_create_button()` — line 37
- `_create_tools_panel()` → `_create_button()` — line 38
- `_create_tools_panel()` → `_create_button()` — line 39

### res://biome_generator.gd

- Script type: **Other**
- Extends: `Node`
- Signals: []
- Export variables: []
- Detected functions: 6

#### Function List

- `setup()` — line 21
- `get_temperature()` — line 41
- `get_moisture()` — line 49
- `get_biome()` — line 57
- `get_biome_color()` — line 79
- `smooth_range()` — line 152

#### Resolved Calls Within This Script

- `get_biome()` → `get_temperature()` — line 58
- `get_biome()` → `get_moisture()` — line 59
- `get_biome_color()` → `get_temperature()` — line 80
- `get_biome_color()` → `get_moisture()` — line 81
- `get_biome_color()` → `smooth_range()` — line 95
- `get_biome_color()` → `smooth_range()` — line 110
- `get_biome_color()` → `smooth_range()` — line 117
- `get_biome_color()` → `smooth_range()` — line 134

### res://developer_tools/editor/developer_tools.gd

- Script type: **Editor**
- Extends: `EditorScript`
- Signals: []
- Export variables: []
- Detected functions: 4

#### Function List

- `_run()` — line 35
- `scan_directory()` — line 70
- `generate_report()` — line 102
- `append_file_content()` — line 134

#### Resolved Calls Within This Script

- `_run()` → `scan_directory()` — line 44
- `_run()` → `generate_report()` — line 48
- `scan_directory()` → `scan_directory()` — line 89
- `generate_report()` → `append_file_content()` — line 125

### res://grass_generator.gd

- Script type: **Other**
- Extends: `Node3D`
- Signals: []
- Export variables: ["@export var grass_attempts: int = 24000"]
- Detected functions: 9

#### Function List

- `setup()` — line 18
- `setup_materials()` — line 41
- `create_material()` — line 62
- `setup_grass_mesh()` — line 77
- `add_grass_blade()` — line 93
- `get_ground_height()` — line 151
- `generate()` — line 166
- `get_grass_chance()` — line 278
- `create_grass_batch()` — line 301

#### Resolved Calls Within This Script

- `<script_scope>()` → `setup_materials()` — line 33
- `<script_scope>()` → `setup_grass_mesh()` — line 34
- `setup_materials()` → `create_material()` — line 46
- `setup_materials()` → `create_material()` — line 50
- `setup_materials()` → `create_material()` — line 54
- `setup_materials()` → `create_material()` — line 58
- `setup_grass_mesh()` → `add_grass_blade()` — line 83
- `setup_grass_mesh()` → `add_grass_blade()` — line 84
- `setup_grass_mesh()` → `add_grass_blade()` — line 85
- `setup_grass_mesh()` → `add_grass_blade()` — line 86
- `generate()` → `get_ground_height()` — line 189
- `generate()` → `get_ground_height()` — line 196
- `generate()` → `get_ground_height()` — line 201
- `generate()` → `get_grass_chance()` — line 225
- `generate()` → `create_grass_batch()` — line 264

### res://hotbar_system.gd

- Script type: **Other**
- Extends: `RefCounted`
- Signals: []
- Export variables: []
- Detected functions: 8

#### Function List

- `_init()` — line 10
- `select_slot()` — line 15
- `select_next()` — line 25
- `select_previous()` — line 30
- `get_selected_slot()` — line 35
- `get_selected_item()` — line 42
- `get_selected_slot_index()` — line 51
- `has_selected_item()` — line 55

#### Resolved Calls Within This Script

- `get_selected_item()` → `get_selected_slot()` — line 43
- `has_selected_item()` → `get_selected_item()` — line 56

### res://inventory_data.gd

- Script type: **Other**
- Extends: `RefCounted`
- Signals: []
- Export variables: []
- Detected functions: 12

#### Function List

- `_init()` — line 12
- `create_slot()` — line 25
- `is_slot_empty()` — line 32
- `get_slot()` — line 39
- `get_all_slots()` — line 46
- `add_item()` — line 54
- `remove_item()` — line 112
- `get_item_count()` — line 146
- `has_empty_slot()` — line 160
- `is_full()` — line 168
- `clear_container()` — line 172
- `swap_slots()` — line 183

#### Resolved Calls Within This Script

- `_init()` → `create_slot()` — line 16
- `add_item()` → `is_slot_empty()` — line 89
- `add_item()` → `create_slot()` — line 94
- `remove_item()` → `get_item_count()` — line 116
- `remove_item()` → `create_slot()` — line 135
- `has_empty_slot()` → `is_slot_empty()` — line 162
- `is_full()` → `has_empty_slot()` — line 169
- `clear_container()` → `create_slot()` — line 174

### res://inventory_manager.gd

- Script type: **Other**
- Extends: `Node`
- Signals: []
- Export variables: []
- Detected functions: 12

#### Function List

- `_ready()` — line 16
- `add_item()` — line 43
- `remove_item()` — line 50
- `get_item_count()` — line 57
- `get_selected_item()` — line 68
- `get_selected_hotbar_item()` — line 75
- `select_hotbar_slot()` — line 79
- `add_item_to_hotbar()` — line 86
- `remove_item_from_hotbar()` — line 93
- `get_hotbar_item_count()` — line 100
- `move_or_merge_slots()` — line 111
- `swap_between_containers()` — line 199

#### Resolved Calls Within This Script

- `_ready()` → `add_item()` — line 29
- `_ready()` → `add_item()` — line 30
- `_ready()` → `add_item()` — line 31
- `_ready()` → `get_item_count()` — line 34
- `_ready()` → `get_item_count()` — line 35
- `_ready()` → `get_item_count()` — line 36
- `get_selected_hotbar_item()` → `get_selected_item()` — line 76
- `<script_scope>()` → `move_or_merge_slots()` — line 206

### res://inventory_ui.gd

- Script type: **Other**
- Extends: `CanvasLayer`
- Signals: []
- Export variables: []
- Detected functions: 16

#### Function List

- `_ready()` — line 31
- `_process()` — line 49
- `_input()` — line 65
- `handle_inventory_click()` — line 111
- `pick_item()` — line 179
- `cancel_selection()` — line 211
- `clear_selection()` — line 222
- `update_cursor_display()` — line 234
- `create_cursor_ui()` — line 269
- `create_inventory_ui()` — line 321
- `create_slot()` — line 394
- `refresh_inventory()` — line 461
- `refresh_all_containers()` — line 489
- `open_inventory()` — line 503
- `close_inventory()` — line 521
- `toggle_inventory()` — line 539

#### Resolved Calls Within This Script

- `_ready()` → `create_inventory_ui()` — line 34
- `_ready()` → `create_cursor_ui()` — line 35
- `_input()` → `toggle_inventory()` — line 73
- `_input()` → `cancel_selection()` — line 78
- `_input()` → `close_inventory()` — line 82
- `_input()` → `handle_inventory_click()` — line 102
- `handle_inventory_click()` → `pick_item()` — line 144
- `handle_inventory_click()` → `cancel_selection()` — line 153
- `handle_inventory_click()` → `refresh_all_containers()` — line 170
- `handle_inventory_click()` → `clear_selection()` — line 172
- `<script_scope>()` → `update_cursor_display()` — line 195
- `cancel_selection()` → `clear_selection()` — line 215
- `create_inventory_ui()` → `create_slot()` — line 387
- `refresh_all_containers()` → `refresh_inventory()` — line 491
- `open_inventory()` → `refresh_all_containers()` — line 510
- `close_inventory()` → `clear_selection()` — line 525
- `toggle_inventory()` → `close_inventory()` — line 542
- `toggle_inventory()` → `open_inventory()` — line 544

### res://item_database.gd

- Script type: **Other**
- Extends: `RefCounted`
- Signals: []
- Export variables: []
- Detected functions: 4

#### Function List

- `get_item()` — line 38
- `has_item()` — line 45
- `get_all_item_ids()` — line 49
- `get_max_stack()` — line 53

#### Resolved Calls Within This Script

- `get_max_stack()` → `get_item()` — line 54

### res://rock_generator.gd

- Script type: **Other**
- Extends: `Node3D`
- Signals: []
- Export variables: ["@export var rock_attempts: int = 5000"]
- Detected functions: 8

#### Function List

- `setup()` — line 23
- `setup_materials()` — line 49
- `create_material()` — line 74
- `setup_rock_mesh()` — line 88
- `get_ground_height()` — line 103
- `generate()` — line 118
- `get_rock_chance()` — line 257
- `create_rock_batch()` — line 280

#### Resolved Calls Within This Script

- `<script_scope>()` → `setup_materials()` — line 41
- `<script_scope>()` → `setup_rock_mesh()` — line 42
- `setup_materials()` → `create_material()` — line 55
- `setup_materials()` → `create_material()` — line 60
- `setup_materials()` → `create_material()` — line 65
- `setup_materials()` → `create_material()` — line 70
- `generate()` → `get_ground_height()` — line 143
- `generate()` → `get_ground_height()` — line 150
- `generate()` → `get_ground_height()` — line 155
- `generate()` → `get_rock_chance()` — line 179
- `generate()` → `create_rock_batch()` — line 242

### res://scenes/building_system.gd

- Script type: **Other**
- Extends: `Node3D`
- Signals: []
- Export variables: ["@export var player_body: CollisionObject3D", "@export var rotation_speed: float = 90.0", "@export var grid_size: float = 1.0"]
- Detected functions: 9

#### Function List

- `_ready()` — line 28
- `create_preview()` — line 59
- `_unhandled_input()` — line 90
- `_process()` — line 121
- `snap_to_grid()` — line 145
- `validate_placement()` — line 156
- `update_preview_color()` — line 173
- `update_preview()` — line 192
- `place_floor()` — line 259

#### Resolved Calls Within This Script

- `_ready()` → `create_preview()` — line 49
- `_unhandled_input()` → `place_floor()` — line 114
- `_process()` → `update_preview()` — line 138
- `update_preview()` → `snap_to_grid()` — line 224
- `update_preview()` → `snap_to_grid()` — line 228
- `update_preview()` → `validate_placement()` — line 246
- `update_preview()` → `update_preview_color()` — line 250

### res://scenes/hotbar_ui.gd

- Script type: **Other**
- Extends: `CanvasLayer`
- Signals: []
- Export variables: []
- Detected functions: 9

#### Function List

- `_ready()` — line 18
- `_input()` — line 32
- `create_hotbar()` — line 50
- `create_slot()` — line 83
- `refresh_hotbar()` — line 154
- `update_selection()` — line 185
- `select_slot()` — line 206
- `select_previous_slot()` — line 217
- `select_next_slot()` — line 228

#### Resolved Calls Within This Script

- `_ready()` → `create_hotbar()` — line 23
- `_ready()` → `update_selection()` — line 24
- `_ready()` → `refresh_hotbar()` — line 25
- `_input()` → `select_previous_slot()` — line 38
- `_input()` → `select_next_slot()` — line 42
- `create_hotbar()` → `create_slot()` — line 76
- `select_slot()` → `update_selection()` — line 214
- `select_previous_slot()` → `update_selection()` — line 225
- `select_next_slot()` → `update_selection()` — line 236

### res://scenes/inventory_slot.gd

- Script type: **Other**
- Extends: `PanelContainer`
- Signals: []
- Export variables: []
- Detected functions: 10

#### Function List

- `_ready()` — line 17
- `set_slot_number()` — line 29
- `get_slot_number()` — line 38
- `set_show_slot_number()` — line 42
- `set_show_item_name()` — line 51
- `set_data()` — line 59
- `get_data()` — line 92
- `clear()` — line 100
- `set_selected()` — line 111
- `set_hover()` — line 115

#### Resolved Calls Within This Script

- `set_data()` → `clear()` — line 63
- `set_data()` → `clear()` — line 70

### res://scenes/island_generator.gd

- Script type: **Other**
- Extends: `Node3D`
- Signals: []
- Export variables: ["@export var world_seed: int = 12345", "@export var map_size: float = 1024.0", "@export var resolution: int = 129"]
- Detected functions: 9

#### Function List

- `_ready()` — line 40
- `setup_noise()` — line 109
- `generate_island()` — line 128
- `get_height()` — line 218
- `get_surface_height()` — line 288
- `smooth_range()` — line 375
- `add_terrain_vertex()` — line 394
- `get_terrain_color()` — line 409
- `create_ocean()` — line 455

#### Resolved Calls Within This Script

- `_ready()` → `setup_noise()` — line 53
- `_ready()` → `generate_island()` — line 59
- `_ready()` → `create_ocean()` — line 60
- `generate_island()` → `get_height()` — line 148
- `generate_island()` → `get_height()` — line 154
- `generate_island()` → `get_height()` — line 160
- `generate_island()` → `get_height()` — line 166
- `generate_island()` → `add_terrain_vertex()` — line 171
- `generate_island()` → `add_terrain_vertex()` — line 172
- `generate_island()` → `add_terrain_vertex()` — line 173
- `generate_island()` → `add_terrain_vertex()` — line 176
- `generate_island()` → `add_terrain_vertex()` — line 177
- `generate_island()` → `add_terrain_vertex()` — line 178
- `get_height()` → `smooth_range()` — line 262
- `get_height()` → `smooth_range()` — line 268
- `get_surface_height()` → `get_height()` — line 332
- `get_surface_height()` → `get_height()` — line 338
- `get_surface_height()` → `get_height()` — line 344
- `get_surface_height()` → `get_height()` — line 350
- `<script_scope>()` → `get_terrain_color()` — line 399
- `<script_scope>()` → `smooth_range()` — line 439

### res://scenes/island_generator_backup.gd

- Script type: **Backup**
- Extends: `Node3D`
- Signals: []
- Export variables: ["@export var world_seed: int = 12345", "@export var map_size: float = 1024.0", "@export var resolution: int = 129"]
- Detected functions: 6

#### Function List

- `_ready()` — line 11
- `generate_island()` — line 20
- `add_terrain_vertex()` — line 85
- `get_terrain_color()` — line 90
- `get_height()` — line 103
- `create_ocean()` — line 128

#### Resolved Calls Within This Script

- `_ready()` → `generate_island()` — line 12
- `_ready()` → `create_ocean()` — line 13
- `generate_island()` → `get_height()` — line 38
- `generate_island()` → `get_height()` — line 39
- `generate_island()` → `get_height()` — line 40
- `generate_island()` → `get_height()` — line 41
- `generate_island()` → `add_terrain_vertex()` — line 44
- `generate_island()` → `add_terrain_vertex()` — line 45
- `generate_island()` → `add_terrain_vertex()` — line 46
- `generate_island()` → `add_terrain_vertex()` — line 48
- `generate_island()` → `add_terrain_vertex()` — line 49
- `generate_island()` → `add_terrain_vertex()` — line 50
- `add_terrain_vertex()` → `get_terrain_color()` — line 86

### res://scenes/player.gd

- Script type: **Other**
- Extends: `CharacterBody3D`
- Signals: []
- Export variables: ["@export var walk_speed: float = 5.0", "@export var run_speed: float = 9.0", "@export var jump_velocity: float = 4.5", "@export var mouse_sensitivity: float = 0.003", "@export var rotation_speed: float = 10.0", "@export var fly_speed: float = 18.0", "@export var fly_boost_speed: float = 45.0"]
- Detected functions: 7

#### Function List

- `_ready()` — line 26
- `_unhandled_input()` — line 37
- `toggle_developer_mode()` — line 72
- `_physics_process()` — line 99
- `process_survival()` — line 114
- `process_flight()` — line 171
- `rotate_visual()` — line 233

#### Resolved Calls Within This Script

- `_unhandled_input()` → `toggle_developer_mode()` — line 43
- `_physics_process()` → `process_flight()` — line 103
- `_physics_process()` → `process_survival()` — line 107
- `process_survival()` → `rotate_visual()` — line 161
- `process_flight()` → `rotate_visual()` — line 223

### res://test_hotbar_system.gd

- Script type: **Test**
- Extends: `SceneTree`
- Signals: []
- Export variables: []
- Detected functions: 1

#### Function List

- `_initialize()` — line 7

### res://test_inventory_data.gd

- Script type: **Test**
- Extends: `SceneTree`
- Signals: []
- Export variables: []
- Detected functions: 1

#### Function List

- `_initialize()` — line 6

### res://test_item_database.gd

- Script type: **Test**
- Extends: `SceneTree`
- Signals: []
- Export variables: []
- Detected functions: 1

#### Function List

- `_initialize()` — line 6

### res://vegetation_generator.gd

- Script type: **Other**
- Extends: `Node3D`
- Signals: []
- Export variables: []
- Detected functions: 13

#### Function List

- `setup()` — line 24
- `setup_materials()` — line 45
- `generate()` — line 58
- `get_tree_obstacle_radius()` — line 157
- `get_spawn_chance()` — line 180
- `create_trunk()` — line 203
- `create_leaf_sphere()` — line 229
- `create_leaf_cone()` — line 262
- `create_tree()` — line 295
- `create_grassland_tree()` — line 335
- `create_forest_tree()` — line 366
- `create_mountain_tree()` — line 405
- `create_swamp_tree()` — line 446

#### Resolved Calls Within This Script

- `<script_scope>()` → `setup_materials()` — line 39
- `generate()` → `get_spawn_chance()` — line 113
- `generate()` → `create_tree()` — line 126
- `generate()` → `get_tree_obstacle_radius()` — line 137
- `<script_scope>()` → `create_grassland_tree()` — line 314
- `<script_scope>()` → `create_forest_tree()` — line 317
- `<script_scope>()` → `create_mountain_tree()` — line 320
- `<script_scope>()` → `create_swamp_tree()` — line 323
- `create_grassland_tree()` → `create_trunk()` — line 339
- `create_grassland_tree()` → `create_leaf_sphere()` — line 349
- `create_forest_tree()` → `create_trunk()` — line 370
- `create_forest_tree()` → `create_leaf_sphere()` — line 377
- `create_forest_tree()` → `create_leaf_sphere()` — line 385
- `create_forest_tree()` → `create_leaf_sphere()` — line 392
- `create_mountain_tree()` → `create_trunk()` — line 409
- `create_mountain_tree()` → `create_leaf_cone()` — line 416
- `create_mountain_tree()` → `create_leaf_cone()` — line 424
- `create_mountain_tree()` → `create_leaf_cone()` — line 432
- `create_swamp_tree()` → `create_leaf_sphere()` — line 478
- `create_swamp_tree()` → `create_leaf_sphere()` — line 485

### res://world_obstacle_registry.gd

- Script type: **Other**
- Extends: `Node`
- Signals: []
- Export variables: []
- Detected functions: 4

#### Function List

- `register_obstacle()` — line 15
- `is_area_blocked()` — line 32
- `clear_obstacles()` — line 72
- `get_obstacle_count()` — line 81

## 7. CROSS-SCRIPT RELATIONSHIP ANALYSIS

### Analysis Summary

- Detected script relationships: 23
- Resolved cross-script calls: 12
- Unresolved receiver calls: 804

### Script Classification

- Plugin: 2
- Backup: 2
- Other: 15
- Editor: 1
- Test: 3

### Autoload Registry

No Autoload entries detected.

### Script Relationships

- `res://addons/zombiegarden_developer_tools/plugin.gd` → `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd` (preload/load)
- `res://inventory_data.gd` → `res://item_database.gd` (preload/load)
- `res://inventory_data.gd` → `res://item_database.gd` (function_call)
- `res://inventory_manager.gd` → `res://inventory_data.gd` (preload/load)
- `res://inventory_manager.gd` → `res://hotbar_system.gd` (preload/load)
- `res://inventory_manager.gd` → `res://item_database.gd` (preload/load)
- `res://inventory_manager.gd` → `res://item_database.gd` (function_call)
- `res://inventory_ui.gd` → `res://item_database.gd` (preload/load)
- `res://inventory_ui.gd` → `res://item_database.gd` (function_call)
- `res://scenes/hotbar_ui.gd` → `res://item_database.gd` (preload/load)
- `res://scenes/hotbar_ui.gd` → `res://item_database.gd` (function_call)
- `res://scenes/inventory_slot.gd` → `res://item_database.gd` (preload/load)
- `res://scenes/inventory_slot.gd` → `res://item_database.gd` (function_call)
- `res://scenes/island_generator.gd` → `res://biome_generator.gd` (preload/load)
- `res://scenes/island_generator.gd` → `res://vegetation_generator.gd` (preload/load)
- `res://scenes/island_generator.gd` → `res://grass_generator.gd` (preload/load)
- `res://scenes/island_generator.gd` → `res://rock_generator.gd` (preload/load)
- `res://test_hotbar_system.gd` → `res://inventory_data.gd` (preload/load)
- `res://test_hotbar_system.gd` → `res://hotbar_system.gd` (preload/load)
- `res://test_inventory_data.gd` → `res://inventory_data.gd` (preload/load)
- `res://test_item_database.gd` → `res://item_database.gd` (preload/load)
- `res://test_item_database.gd` → `res://item_database.gd` (function_call)
- `res://vegetation_generator.gd` → `res://grass_generator.gd` (preload/load)

### Resolved Cross-Script Function Calls

- `res://inventory_data.gd`: `add_item()` → `res://item_database.gd.has_item()` — line 55
- `res://inventory_data.gd`: `add_item()` → `res://item_database.gd.get_max_stack()` — line 63
- `res://inventory_manager.gd`: `<script_scope>()` → `res://item_database.gd.get_max_stack()` — line 159
- `res://inventory_ui.gd`: `update_cursor_display()` → `res://item_database.gd.get_item()` — line 249
- `res://inventory_ui.gd`: `refresh_inventory()` → `res://item_database.gd.get_item()` — line 475
- `res://scenes/hotbar_ui.gd`: `refresh_hotbar()` → `res://item_database.gd.get_item()` — line 171
- `res://scenes/inventory_slot.gd`: `set_data()` → `res://item_database.gd.get_item()` — line 73
- `res://test_item_database.gd`: `_initialize()` → `res://item_database.gd.get_all_item_ids()` — line 10
- `res://test_item_database.gd`: `_initialize()` → `res://item_database.gd.get_item()` — line 12
- `res://test_item_database.gd`: `_initialize()` → `res://item_database.gd.has_item()` — line 14
- `res://test_item_database.gd`: `_initialize()` → `res://item_database.gd.get_max_stack()` — line 16
- `res://test_item_database.gd`: `_initialize()` → `res://item_database.gd.get_item()` — line 18

### Analysis Limitations

- Only statically identifiable script references are resolved.
- Dynamic loading and runtime-generated references may not be detected.
- Calls through get_node(), dynamic variables, or inferred object types may remain unresolved.
- A detected relationship does not prove that the code path executes at runtime.

## 8. SCENE & NODE ANALYSIS

- Total analyzed scenes: 8

### SCENE: `res://developer_tools/TestGeneratedScene.tscn`

- Total Nodes: 2

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `TestGeneratedScene` | `Node3D` | `-` | `-` |
| `GeneratedCube` | `MeshInstance3D` | `-` | `-` |

### SCENE: `res://developer_tools/TestGeneratedUI.tscn`

- Total Nodes: 6

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `GeneratedUI` | `Control` | `-` | `-` |
| `MainPanel` | `PanelContainer` | `-` | `-` |
| `MainPanel/Content` | `VBoxContainer` | `-` | `-` |
| `MainPanel/Content/Title` | `Label` | `-` | `-` |
| `MainPanel/Content/Description` | `Label` | `-` | `-` |
| `MainPanel/Content/StartButton` | `Button` | `-` | `-` |

### SCENE: `res://developer_tools/TestInspectorScene.tscn`

- Total Nodes: 3

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `TestInspectorScene` | `Node3D` | `-` | `-` |
| `MainLight` | `DirectionalLight3D` | `-` | `-` |
| `MainCamera` | `Camera3D` | `-` | `-` |

### SCENE: `res://scenes/hotbar_ui.tscn`

- Total Nodes: 1

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `HotbarUI` | `CanvasLayer` | `res://scenes/hotbar_ui.gd` | `-` |

### SCENE: `res://scenes/inventory_slot.tscn`

- Total Nodes: 7

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `InventorySlot` | `PanelContainer` | `res://scenes/inventory_slot.gd` | `-` |
| `MarginContainer` | `MarginContainer` | `-` | `-` |
| `MarginContainer/Root` | `Control` | `-` | `-` |
| `MarginContainer/Root/ItemIcon` | `TextureRect` | `-` | `-` |
| `MarginContainer/Root/AmountLabel` | `Label` | `-` | `-` |
| `MarginContainer/Root/SlotNumber` | `Label` | `-` | `-` |
| `MarginContainer/Root/Highlight` | `ColorRect` | `-` | `-` |

### SCENE: `res://scenes/inventory_ui.tscn`

- Total Nodes: 1

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `InventoryUI` | `CanvasLayer` | `res://inventory_ui.gd` | `-` |

### SCENE: `res://scenes/player.tscn`

- Total Nodes: 7

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `Player` | `CharacterBody3D` | `res://scenes/player.gd` | `-` |
| `CollisionShape3D` | `CollisionShape3D` | `-` | `-` |
| `CameraPivot` | `Node3D` | `-` | `-` |
| `CameraPivot/SpringArm3D` | `SpringArm3D` | `-` | `-` |
| `CameraPivot/SpringArm3D/Camera3D` | `Camera3D` | `-` | `-` |
| `VisualRoot` | `Node3D` | `-` | `-` |
| `VisualRoot/MeshInstance3D` | `MeshInstance3D` | `-` | `-` |

### SCENE: `res://scenes/world.tscn`

- Total Nodes: 12

| Node Path | Type | Attached Script | Instanced Scene |
|---|---|---|---|
| `World` | `Node3D` | `-` | `-` |
| `Ground` | `StaticBody3D` | `-` | `-` |
| `Ground/MeshInstance3D` | `MeshInstance3D` | `-` | `-` |
| `Ground/CollisionShape3D` | `CollisionShape3D` | `-` | `-` |
| `DirectionalLight3D` | `DirectionalLight3D` | `-` | `-` |
| `WorldEnvironment` | `WorldEnvironment` | `-` | `-` |
| `Player` | `PackedScene` | `-` | `res://scenes/player.tscn` |
| `IslandGenerator` | `Node3D` | `res://scenes/island_generator.gd` | `-` |
| `BuildingSystem` | `Node3D` | `res://scenes/building_system.gd` | `-` |
| `WorldObstacleRegistry` | `Node3D` | `res://world_obstacle_registry.gd` | `-` |
| `HotbarUI` | `PackedScene` | `-` | `res://scenes/hotbar_ui.tscn` |
| `InventoryUI` | `PackedScene` | `-` | `res://scenes/inventory_ui.tscn` |

## 9. DEPENDENCY ANALYSIS

- Total detected references: 30

- `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd` → `res://project.godot` (load/preload)
- `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd` → `res://project.godot` (load/preload)
- `res://addons/zombiegarden_developer_tools/modules/project_scanner_backup.gd` → `res://project.godot` (load/preload)
- `res://addons/zombiegarden_developer_tools/plugin.gd` → `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd` (load/preload)
- `res://inventory_data.gd` → `res://item_database.gd` (load/preload)
- `res://inventory_manager.gd` → `res://inventory_data.gd` (load/preload)
- `res://inventory_manager.gd` → `res://hotbar_system.gd` (load/preload)
- `res://inventory_manager.gd` → `res://item_database.gd` (load/preload)
- `res://inventory_ui.gd` → `res://item_database.gd` (load/preload)
- `res://scenes/hotbar_ui.gd` → `res://item_database.gd` (load/preload)
- `res://scenes/hotbar_ui.tscn` → `res://scenes/hotbar_ui.gd` (scene/resource)
- `res://scenes/inventory_slot.gd` → `res://item_database.gd` (load/preload)
- `res://scenes/inventory_slot.tscn` → `res://scenes/inventory_slot.gd` (scene/resource)
- `res://scenes/inventory_ui.tscn` → `res://inventory_ui.gd` (scene/resource)
- `res://scenes/island_generator.gd` → `res://biome_generator.gd` (load/preload)
- `res://scenes/island_generator.gd` → `res://vegetation_generator.gd` (load/preload)
- `res://scenes/island_generator.gd` → `res://grass_generator.gd` (load/preload)
- `res://scenes/island_generator.gd` → `res://rock_generator.gd` (load/preload)
- `res://scenes/player.tscn` → `res://scenes/player.gd` (scene/resource)
- `res://scenes/world.tscn` → `res://scenes/player.tscn` (scene/resource)
- `res://scenes/world.tscn` → `res://scenes/island_generator.gd` (scene/resource)
- `res://scenes/world.tscn` → `res://scenes/building_system.gd` (scene/resource)
- `res://scenes/world.tscn` → `res://world_obstacle_registry.gd` (scene/resource)
- `res://scenes/world.tscn` → `res://scenes/hotbar_ui.tscn` (scene/resource)
- `res://scenes/world.tscn` → `res://scenes/inventory_ui.tscn` (scene/resource)
- `res://test_hotbar_system.gd` → `res://inventory_data.gd` (load/preload)
- `res://test_hotbar_system.gd` → `res://hotbar_system.gd` (load/preload)
- `res://test_inventory_data.gd` → `res://inventory_data.gd` (load/preload)
- `res://test_item_database.gd` → `res://item_database.gd` (load/preload)
- `res://vegetation_generator.gd` → `res://grass_generator.gd` (load/preload)

## 10. ANALYSIS WARNINGS

### Missing References

Khong phat hien tham chieu res:// bi thieu.

### Duplicate Class Names

Khong phat hien class_name trung ten.

## 11. SOURCE FILE CONTENTS

### FILE: `res://PROJECT_STRUCTURE_AUDIT.md`

- Category: Documents
- Size: 2.37 KB

````text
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
````

### FILE: `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd`

- Category: Scripts
- Size: 28.28 KB

````text

extends RefCounted

const REPORT_PATH := "res://ZombieGarden_Project_Report.md"

const EXCLUDED_DIRS := [
	".godot",
	".git",
	".import",
	"__pycache__"
]

const TEXT_EXTENSIONS := [
	"gd", "uid", "tscn", "tres", "godot", "cfg",
	"json", "md", "txt", "shader", "gdshader",
	"cs", "xml", "csv", "toml", "yaml", "yml",
	"import"
]

const CATEGORY_EXTENSIONS := {
	"Scripts": ["gd", "cs"],
	"Scenes": ["tscn", "scn"],
	"Resources": ["tres", "res"],
	"Textures": ["png", "jpg", "jpeg", "webp", "svg", "bmp", "tga", "exr", "hdr"],
	"Audio": ["wav", "ogg", "mp3", "flac"],
	"3D Models": ["glb", "gltf", "obj", "fbx", "dae", "blend"],
	"Materials": ["material", "mat"],
	"Shaders": ["shader", "gdshader"],
	"Fonts": ["ttf", "otf", "woff", "woff2"],
	"Data": ["json", "csv", "toml", "yaml", "yml", "cfg", "godot", "uid", "import"],
	"Documents": ["md", "txt", "xml"],
	"Archives": ["zip", "7z", "rar", "tar", "gz"]
}

var all_files: Array[String] = []
var unreadable_files: Array[String] = []

var missing_references: Array[Dictionary] = []
var dependencies: Array[Dictionary] = []

var script_information: Array[Dictionary] = []
var scene_information: Array[Dictionary] = []

var cross_script_calls: Array[Dictionary] = []
var script_relationships: Array[Dictionary] = []

var duplicate_classes: Array[String] = []

var internal_function_call_count := 0
var receiver_function_call_count := 0
var resolved_cross_script_call_count := 0
var unresolved_cross_script_call_count := 0

var report := ""

var text_file_count := 0
var binary_file_count := 0
var total_size := 0

var category_counts: Dictionary = {}
var class_registry: Dictionary = {}
var autoload_registry: Dictionary = {}

var script_path_registry: Dictionary = {}


func scan_project() -> void:
	all_files.clear()
	unreadable_files.clear()
	missing_references.clear()
	dependencies.clear()
	script_information.clear()
	scene_information.clear()
	cross_script_calls.clear()
	script_relationships.clear()
	duplicate_classes.clear()

	internal_function_call_count = 0
	receiver_function_call_count = 0
	resolved_cross_script_call_count = 0
	unresolved_cross_script_call_count = 0

	report = ""
	text_file_count = 0
	binary_file_count = 0
	total_size = 0

	category_counts.clear()
	class_registry.clear()
	autoload_registry.clear()
	script_path_registry.clear()

	print("=== ZOMBIE GARDEN PROJECT ANALYZER ===")
	print("Dang quet project...")

	scan_directory("res://")
	all_files.sort()

	load_autoload_registry()
	analyze_project_files()
	resolve_cross_script_relationships()
	check_duplicate_classes()

	generate_report()
	save_report()


func save_report() -> void:
	var file := FileAccess.open(REPORT_PATH, FileAccess.WRITE)

	if file == null:
		push_error(
			"Khong the tao Project Report! Error: %s"
			% error_string(FileAccess.get_open_error())
		)
		return

	file.store_string(report)
	file.close()

	print("Phan tich hoan tat!")
	print("Tong so file: ", all_files.size())
	print("Script da phan tich: ", script_information.size())
	print("Scene da phan tich: ", scene_information.size())
	print("Tham chieu bi thieu: ", missing_references.size())
	print("Class trung ten: ", duplicate_classes.size())
	print("Cross-script calls: ", resolved_cross_script_call_count)
	print("Bao cao: ", REPORT_PATH)


func scan_directory(path: String) -> void:
	var dir := DirAccess.open(path)

	if dir == null:
		push_warning("Khong the truy cap: " + path)
		return

	dir.list_dir_begin()

	var entry := dir.get_next()

	while entry != "":
		if entry.begins_with("."):
			entry = dir.get_next()
			continue

		var full_path := path.path_join(entry)

		if dir.current_is_dir():
			if not EXCLUDED_DIRS.has(entry):
				scan_directory(full_path)
		else:
			if full_path != REPORT_PATH:
				all_files.append(full_path)

		entry = dir.get_next()

	dir.list_dir_end()


func analyze_project_files() -> void:
	for path in all_files:
		var size := FileAccess.get_size(path)
		total_size += size

		var category := get_file_category(path)
		category_counts[category] = int(category_counts.get(category, 0)) + 1

		var extension := path.get_extension().to_lower()

		if TEXT_EXTENSIONS.has(extension):
			text_file_count += 1
		else:
			binary_file_count += 1

		if extension in ["gd", "tscn", "tres", "godot", "cfg"]:
			analyze_text_file(path)

	check_duplicate_classes()


func analyze_text_file(path: String) -> void:
	var file := FileAccess.open(path, FileAccess.READ)

	if file == null:
		record_unreadable_file(path)
		return

	var content := file.get_as_text()
	var read_error := file.get_error()
	file.close()

	if read_error != OK and read_error != ERR_FILE_EOF:
		record_unreadable_file(path)
		return

	var extension := path.get_extension().to_lower()

	if extension == "gd":
		analyze_script(path, content)

	if extension == "tscn":
		analyze_scene(path, content)

	analyze_references(path, content)


func record_unreadable_file(path: String) -> void:
	if not unreadable_files.has(path):
		unreadable_files.append(path)

	push_warning("Khong doc duoc file: " + path)


# ==================================================
# AUTOLOAD ANALYSIS
# ==================================================

func load_autoload_registry() -> void:
	var config := ConfigFile.new()
	var error := config.load("res://project.godot")

	if error != OK:
		return

	if not config.has_section("autoload"):
		return

	for key in config.get_section_keys("autoload"):
		var value := str(config.get_value("autoload", key))

		value = value.replace("*", "")
		value = value.strip_edges()

		if value.begins_with("res://"):
			autoload_registry[key] = value


# ==================================================
# SCRIPT ANALYSIS
# ==================================================

func analyze_script(path: String, content: String) -> void:
	var info := {
		"path": path,
		"class_name": "",
		"extends": "",
		"signals": [],
		"exports": [],
		"functions": [],
		"internal_calls": [],
		"receiver_calls": [],
		"script_references": [],
		"aliases": {},
		"script_type": classify_script(path)
	}

	var class_regex := RegEx.new()
	class_regex.compile("(?m)^\\s*class_name\\s+([A-Za-z0-9_]+)")

	var class_match := class_regex.search(content)

	if class_match != null:
		var class_name_found := class_match.get_string(1)
		info["class_name"] = class_name_found

		if not class_registry.has(class_name_found):
			class_registry[class_name_found] = []

		class_registry[class_name_found].append(path)

	var extends_regex := RegEx.new()
	extends_regex.compile("(?m)^\\s*extends\\s+([^\n]+)")

	var extends_match := extends_regex.search(content)

	if extends_match != null:
		info["extends"] = extends_match.get_string(1).strip_edges()

	var signal_regex := RegEx.new()
	signal_regex.compile("(?m)^\\s*signal\\s+([A-Za-z0-9_]+)")

	for result in signal_regex.search_all(content):
		info["signals"].append(result.get_string(1))

	var export_regex := RegEx.new()
	export_regex.compile("(?m)^\\s*@export[^\n]*")

	for result in export_regex.search_all(content):
		info["exports"].append(result.get_string(0).strip_edges())

	analyze_script_references(content, info)
	analyze_script_functions(content, info)

	script_information.append(info)
	script_path_registry[path] = info


func classify_script(path: String) -> String:
	var lower_path := path.to_lower()
	var file_name := path.get_file().to_lower()

	if "backup" in file_name or "_old" in file_name:
		return "Backup"

	if "/test" in lower_path or "_test" in file_name:
		return "Test"

	if lower_path.begins_with("res://addons/"):
		return "Plugin"

	if lower_path.contains("/editor/") or lower_path.contains("/developer_tools/"):
		return "Editor"

	for autoload_name in autoload_registry:
		if autoload_registry[autoload_name] == path:
			return "Autoload"

	if lower_path.contains("/player/") \
	or lower_path.contains("/world/") \
	or lower_path.contains("/building/") \
	or lower_path.contains("/inventory/"):
		return "Gameplay"

	return "Other"


func analyze_script_references(content: String, info: Dictionary) -> void:
	var reference_regex := RegEx.new()
	reference_regex.compile(
		"(?m)^\\s*(?:const|var)\\s+([A-Za-z_][A-Za-z0-9_]*)\\s*:?[^=]*=\\s*(?:preload|load)\\s*\\(\\s*[\"'](res://[^\"']+)[\"']\\s*\\)"
	)

	for result in reference_regex.search_all(content):
		var alias := result.get_string(1)
		var target_path := result.get_string(2)

		info["aliases"][alias] = target_path
		info["script_references"].append({
			"alias": alias,
			"path": target_path
		})


func analyze_script_functions(content: String, info: Dictionary) -> void:
	var function_regex := RegEx.new()
	function_regex.compile(
		"^\\s*(?:static\\s+)?func\\s+([A-Za-z_][A-Za-z0-9_]*)\\s*\\("
	)

	var function_names: Array[String] = []
	var lines := content.split("\n")

	for index in range(lines.size()):
		var result := function_regex.search(lines[index])

		if result == null:
			continue

		var function_name := result.get_string(1)
		function_names.append(function_name)

		info["functions"].append({
			"name": function_name,
			"line": index + 1
		})

	var direct_call_regex := RegEx.new()
	direct_call_regex.compile(
		"(?<![A-Za-z0-9_.])([A-Za-z_][A-Za-z0-9_]*)\\s*\\("
	)

	var receiver_call_regex := RegEx.new()
	receiver_call_regex.compile(
		"([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*\\("
	)

	var current_function := "<script_scope>"

	for index in range(lines.size()):
		var source_line: String = lines[index]
		var declaration_match := function_regex.search(source_line)

		if declaration_match != null:
			current_function = declaration_match.get_string(1)
			continue

		if not source_line.strip_edges().is_empty() \
		and not source_line.begins_with(" ") \
		and not source_line.begins_with("\t"):
			current_function = "<script_scope>"

		var comment_position := source_line.find("#")

		if comment_position >= 0:
			source_line = source_line.substr(0, comment_position)

		for receiver_match in receiver_call_regex.search_all(source_line):
			info["receiver_calls"].append({
				"from": current_function,
				"receiver": receiver_match.get_string(1),
				"method": receiver_match.get_string(2),
				"line": index + 1
			})

		for direct_match in direct_call_regex.search_all(source_line):
			var called_name := direct_match.get_string(1)

			if function_names.has(called_name):
				info["internal_calls"].append({
					"from": current_function,
					"to": called_name,
					"line": index + 1
				})


# ==================================================
# CROSS-SCRIPT RELATIONSHIP ANALYSIS
# ==================================================

func resolve_cross_script_relationships() -> void:
	cross_script_calls.clear()
	script_relationships.clear()

	resolved_cross_script_call_count = 0
	unresolved_cross_script_call_count = 0
	receiver_function_call_count = 0

	for info in script_information:
		var aliases: Dictionary = info["aliases"]
		var source_path: String = info["path"]

		for reference in info["script_references"]:
			var target_path: String = reference["path"]

			add_script_relationship(
				source_path,
				target_path,
				"preload/load"
			)

		for call_info in info["receiver_calls"]:
			receiver_function_call_count += 1

			var receiver: String = call_info["receiver"]
			var method: String = call_info["method"]
			var target_path := ""

			if aliases.has(receiver):
				target_path = aliases[receiver]

			elif autoload_registry.has(receiver):
				target_path = autoload_registry[receiver]

			elif class_registry.has(receiver):
				var class_paths: Array = class_registry[receiver]

				if class_paths.size() == 1:
					target_path = class_paths[0]

			if target_path == "":
				unresolved_cross_script_call_count += 1
				continue

			var target_info: Dictionary = script_path_registry.get(
				target_path,
				{}
			)

			if target_info.is_empty():
				unresolved_cross_script_call_count += 1
				continue

			var target_functions: Array = target_info["functions"]
			var function_exists := false

			for function_info in target_functions:
				if function_info["name"] == method:
					function_exists = true
					break

			if not function_exists:
				unresolved_cross_script_call_count += 1
				continue

			var relationship := {
				"source": source_path,
				"target": target_path,
				"from_function": call_info["from"],
				"to_function": method,
				"receiver": receiver,
				"line": call_info["line"]
			}

			cross_script_calls.append(relationship)
			resolved_cross_script_call_count += 1

			add_script_relationship(
				source_path,
				target_path,
				"function_call"
			)


func add_script_relationship(
	source_path: String,
	target_path: String,
	relationship_type: String
) -> void:
	if source_path == target_path:
		return

	for existing in script_relationships:
		if existing["source"] == source_path \
		and existing["target"] == target_path \
		and existing["type"] == relationship_type:
			return

	script_relationships.append({
		"source": source_path,
		"target": target_path,
		"type": relationship_type
	})


# ==================================================
# SCENE ANALYZER
# ==================================================

func analyze_scene(scene_path: String, content: String) -> void:
	var external_resources: Dictionary = {}
	var nodes: Array[Dictionary] = []

	var ext_regex := RegEx.new()
	ext_regex.compile("(?m)^\\[ext_resource\\s+([^\\]]+)\\]")

	for result in ext_regex.search_all(content):
		var attributes := result.get_string(1)

		var resource_id := extract_attribute(attributes, "id")
		var resource_path := extract_attribute(attributes, "path")
		var resource_type := extract_attribute(attributes, "type")

		if resource_id != "" and resource_path != "":
			external_resources[resource_id] = {
				"path": resource_path,
				"type": resource_type
			}

	var current_node: Dictionary = {}

	for line in content.split("\n"):
		if line.begins_with("[node "):
			if not current_node.is_empty():
				finalize_scene_node(current_node, external_resources, nodes)

			var header := line.trim_prefix("[node ").trim_suffix("]")

			var node_name := extract_attribute(header, "name")
			var node_type := extract_attribute(header, "type")
			var node_parent := extract_attribute(header, "parent")

			if node_parent == "":
				node_parent = "."

			var node_path := node_name

			if node_parent != ".":
				node_path = node_parent + "/" + node_name

			var instance_regex := RegEx.new()
			instance_regex.compile(
				"(?:^|\\s)instance\\s*=\\s*ExtResource\\(\"([^\"]+)\"\\)"
			)

			var instance_match := instance_regex.search(header)
			var instance_id := ""

			if instance_match != null:
				instance_id = instance_match.get_string(1)

			current_node = {
				"name": node_name,
				"type": node_type,
				"parent": node_parent,
				"path": node_path,
				"script_id": "",
				"instance_id": instance_id
			}

		elif not current_node.is_empty():
			var clean_line := line.strip_edges()

			var script_regex := RegEx.new()
			script_regex.compile(
				"^script\\s*=\\s*ExtResource\\(\"([^\"]+)\"\\)"
			)

			var script_match := script_regex.search(clean_line)

			if script_match != null:
				current_node["script_id"] = script_match.get_string(1)

	if not current_node.is_empty():
		finalize_scene_node(current_node, external_resources, nodes)

	scene_information.append({
		"path": scene_path,
		"nodes": nodes,
		"node_count": nodes.size()
	})


func finalize_scene_node(
	node: Dictionary,
	external_resources: Dictionary,
	nodes: Array[Dictionary]
) -> void:
	var script_id: String = node.get("script_id", "")
	var instance_id: String = node.get("instance_id", "")

	var script_path := ""
	var instance_path := ""

	if external_resources.has(script_id):
		script_path = external_resources[script_id].get("path", "")

	if external_resources.has(instance_id):
		instance_path = external_resources[instance_id].get("path", "")

	node["script_path"] = script_path
	node["instance_path"] = instance_path

	if node["type"] == "" and instance_path != "":
		node["type"] = "PackedScene"

	nodes.append(node)


func extract_attribute(
	source: String,
	attribute_name: String
) -> String:
	var regex := RegEx.new()

	regex.compile(
		"(?:^|\\s)" + attribute_name + "=\"([^\"]*)\""
	)

	var result := regex.search(source)

	if result == null:
		return ""

	return result.get_string(1)


# ==================================================
# DEPENDENCY ANALYZER
# ==================================================

func analyze_references(source_path: String, content: String) -> void:
	var reference_regex := RegEx.new()

	reference_regex.compile(
		"(?:preload|load)\\s*\\(\\s*[\"']([^\"']+)[\"']\\s*\\)"
	)

	for result in reference_regex.search_all(content):
		register_reference(
			source_path,
			result.get_string(1),
			"load/preload"
		)

	if source_path.get_extension().to_lower() in ["tscn", "tres"]:
		var resource_regex := RegEx.new()
		resource_regex.compile("path=\"([^\"]+)\"")

		for result in resource_regex.search_all(content):
			register_reference(
				source_path,
				result.get_string(1),
				"scene/resource"
			)


func register_reference(
	source_path: String,
	target_path: String,
	reference_type: String
) -> void:
	if not target_path.begins_with("res://"):
		return

	var dependency := {
		"source": source_path,
		"target": target_path,
		"type": reference_type
	}

	dependencies.append(dependency)

	if not FileAccess.file_exists(target_path) \
	and not ResourceLoader.exists(target_path):
		missing_references.append(dependency)


func check_duplicate_classes() -> void:
	duplicate_classes.clear()

	for class_name_found in class_registry:
		var paths: Array = class_registry[class_name_found]

		if paths.size() > 1:
			duplicate_classes.append(
				"%s: %s" % [
					class_name_found,
					", ".join(paths)
				]
			)


# ==================================================
# REPORT GENERATION
# ==================================================

func generate_report() -> void:
	var version_info := Engine.get_version_info()

	var version_string := "%s.%s.%s" % [
		version_info.get("major", 0),
		version_info.get("minor", 0),
		version_info.get("patch", 0)
	]

	report += "# ZOMBIE GARDEN - PROJECT ANALYSIS REPORT\n\n"
	report += "Generated automatically by ZombieGarden Developer Tools.\n\n"

	append_project_information(version_string)
	append_category_summary()
	append_project_structure()
	append_resource_details()
	append_project_configuration()
	append_system_analysis()
	append_cross_script_analysis()
	append_scene_analysis()
	append_dependency_analysis()
	append_error_analysis()
	append_source_contents()
	append_unreadable_files()
	append_scan_summary()


func append_project_information(version_string: String) -> void:
	report += "## 1. PROJECT INFORMATION\n\n"
	report += "- Engine: Godot %s\n" % version_string
	report += "- Project path: `res://`\n"
	report += "- Total files: %d\n" % all_files.size()
	report += "- Total size: %s\n" % format_size(total_size)
	report += "- Text files: %d\n" % text_file_count
	report += "- Non-text files: %d\n\n" % binary_file_count


func append_category_summary() -> void:
	report += "## 2. FILE CATEGORY SUMMARY\n\n"

	for category in CATEGORY_EXTENSIONS:
		var count := int(category_counts.get(category, 0))

		report += "- %s: %d\n" % [
			category,
			count
		]

	report += "- Other: %d\n\n" % int(category_counts.get("Other", 0))


func append_project_structure() -> void:
	report += "## 3. PROJECT FILE STRUCTURE\n\n"

	for path in all_files:
		report += "- `%s` — %s — %s\n" % [
			path,
			get_file_category(path),
			format_size(FileAccess.get_size(path))
		]

	report += "\n"


func append_resource_details() -> void:
	report += "## 4. RESOURCE DETAILS\n\n"

	for path in all_files:
		var extension := path.get_extension().to_lower()

		if TEXT_EXTENSIONS.has(extension):
			continue

		var resource_type := ResourceLoader.get_resource_type(path)

		if resource_type.is_empty():
			resource_type = "Unknown / External file"

		report += "### %s\n\n" % path
		report += "- Category: %s\n" % get_file_category(path)
		report += "- Extension: %s\n" % extension
		report += "- Size: %s\n" % format_size(FileAccess.get_size(path))
		report += "- Resource type: `%s`\n\n" % resource_type


func append_project_configuration() -> void:
	report += "## 5. PROJECT CONFIGURATION\n\n"

	var config := ConfigFile.new()
	var error := config.load("res://project.godot")

	if error != OK:
		report += "Khong doc duoc project.godot.\n\n"
		return

	var main_scene = config.get_value(
		"application",
		"run/main_scene",
		"Not configured"
	)

	report += "### Main Scene\n\n"
	report += "- %s\n\n" % str(main_scene)

	report += "### Autoload\n\n"

	if config.has_section("autoload"):
		for key in config.get_section_keys("autoload"):
			var value = config.get_value("autoload", key)
			report += "- **%s**: `%s`\n" % [key, str(value)]
	else:
		report += "Khong co Autoload.\n"

	report += "\n"


func append_system_analysis() -> void:
	report += "## 6. SCRIPT ANALYSIS\n\n"

	for info in script_information:
		report += "### %s\n\n" % info["path"]
		report += "- Script type: **%s**\n" % info["script_type"]

		if info["class_name"] != "":
			report += "- Class name: `%s`\n" % info["class_name"]

		if info["extends"] != "":
			report += "- Extends: `%s`\n" % info["extends"]

		report += "- Signals: %s\n" % str(info["signals"])
		report += "- Export variables: %s\n" % str(info["exports"])
		report += "- Detected functions: %d\n\n" % info["functions"].size()

		if not info["functions"].is_empty():
			report += "#### Function List\n\n"

			for function_info in info["functions"]:
				report += "- `%s()` — line %d\n" % [
					function_info["name"],
					function_info["line"]
				]

			report += "\n"

		if not info["internal_calls"].is_empty():
			report += "#### Resolved Calls Within This Script\n\n"

			for call_info in info["internal_calls"]:
				report += "- `%s()` → `%s()` — line %d\n" % [
					call_info["from"],
					call_info["to"],
					call_info["line"]
				]

			report += "\n"

		internal_function_call_count += info["internal_calls"].size()


func append_cross_script_analysis() -> void:
	report += "## 7. CROSS-SCRIPT RELATIONSHIP ANALYSIS\n\n"

	report += "### Analysis Summary\n\n"
	report += "- Detected script relationships: %d\n" % script_relationships.size()
	report += "- Resolved cross-script calls: %d\n" % resolved_cross_script_call_count
	report += "- Unresolved receiver calls: %d\n\n" % unresolved_cross_script_call_count

	report += "### Script Classification\n\n"

	var type_counts: Dictionary = {}

	for info in script_information:
		var script_type: String = info["script_type"]
		type_counts[script_type] = int(type_counts.get(script_type, 0)) + 1

	for script_type in type_counts:
		report += "- %s: %d\n" % [
			script_type,
			type_counts[script_type]
		]

	report += "\n### Autoload Registry\n\n"

	if autoload_registry.is_empty():
		report += "No Autoload entries detected.\n\n"
	else:
		for autoload_name in autoload_registry:
			report += "- `%s` → `%s`\n" % [
				autoload_name,
				autoload_registry[autoload_name]
			]

		report += "\n"

	report += "### Script Relationships\n\n"

	if script_relationships.is_empty():
		report += "No script relationships detected.\n\n"
	else:
		for relationship in script_relationships:
			report += "- `%s` → `%s` (%s)\n" % [
				relationship["source"],
				relationship["target"],
				relationship["type"]
			]

		report += "\n"

	report += "### Resolved Cross-Script Function Calls\n\n"

	if cross_script_calls.is_empty():
		report += "No cross-script function calls resolved.\n\n"
	else:
		for call_info in cross_script_calls:
			report += "- `%s`: `%s()` → `%s.%s()` — line %d\n" % [
				call_info["source"],
				call_info["from_function"],
				call_info["target"],
				call_info["to_function"],
				call_info["line"]
			]

		report += "\n"

	report += "### Analysis Limitations\n\n"
	report += "- Only statically identifiable script references are resolved.\n"
	report += "- Dynamic loading and runtime-generated references may not be detected.\n"
	report += "- Calls through get_node(), dynamic variables, or inferred object types may remain unresolved.\n"
	report += "- A detected relationship does not prove that the code path executes at runtime.\n\n"


func append_scene_analysis() -> void:
	report += "## 8. SCENE & NODE ANALYSIS\n\n"
	report += "- Total analyzed scenes: %d\n\n" % scene_information.size()

	for scene in scene_information:
		report += "### SCENE: `%s`\n\n" % scene["path"]
		report += "- Total Nodes: %d\n\n" % scene["node_count"]

		if scene["nodes"].is_empty():
			report += "No nodes detected.\n\n"
			continue

		report += "| Node Path | Type | Attached Script | Instanced Scene |\n"
		report += "|---|---|---|---|\n"

		for node in scene["nodes"]:
			var script_path: String = node["script_path"]
			var instance_path: String = node["instance_path"]

			if script_path == "":
				script_path = "-"

			if instance_path == "":
				instance_path = "-"

			report += "| `%s` | `%s` | `%s` | `%s` |\n" % [
				node["path"],
				node["type"],
				script_path,
				instance_path
			]

		report += "\n"


func append_dependency_analysis() -> void:
	report += "## 9. DEPENDENCY ANALYSIS\n\n"
	report += "- Total detected references: %d\n\n" % dependencies.size()

	for dependency in dependencies:
		report += "- `%s` → `%s` (%s)\n" % [
			dependency["source"],
			dependency["target"],
			dependency["type"]
		]

	report += "\n"


func append_error_analysis() -> void:
	report += "## 10. ANALYSIS WARNINGS\n\n"
	report += "### Missing References\n\n"

	if missing_references.is_empty():
		report += "Khong phat hien tham chieu res:// bi thieu.\n\n"
	else:
		for item in missing_references:
			report += "- `%s` tham chieu den `%s`\n" % [
				item["source"],
				item["target"]
			]

		report += "\n"

	report += "### Duplicate Class Names\n\n"

	if duplicate_classes.is_empty():
		report += "Khong phat hien class_name trung ten.\n\n"
	else:
		for item in duplicate_classes:
			report += "- %s\n" % item

		report += "\n"


func append_source_contents() -> void:
	report += "## 11. SOURCE FILE CONTENTS\n\n"

	for path in all_files:
		if not TEXT_EXTENSIONS.has(path.get_extension().to_lower()):
			continue

		var file := FileAccess.open(path, FileAccess.READ)

		if file == null:
			record_unreadable_file(path)
			continue

		var content := file.get_as_text()
		var read_error := file.get_error()
		file.close()

		if read_error != OK and read_error != ERR_FILE_EOF:
			record_unreadable_file(path)
			continue

		report += "### FILE: `%s`\n\n" % path
		report += "- Category: %s\n" % get_file_category(path)
		report += "- Size: %s\n\n" % format_size(FileAccess.get_size(path))

		var fence := "```"

		while content.contains(fence):
			fence += "`"

		report += fence + "text\n"
		report += content

		if not content.ends_with("\n"):
			report += "\n"

		report += fence + "\n\n"


func append_unreadable_files() -> void:
	report += "## 12. UNREADABLE FILES\n\n"

	if unreadable_files.is_empty():
		report += "All analyzed files were read successfully.\n\n"
		return

	for path in unreadable_files:
		report += "- `%s`\n" % path

	report += "\n"


func append_scan_summary() -> void:
	report += "## 13. ANALYSIS SUMMARY\n\n"

	report += "- Total files: %d\n" % all_files.size()
	report += "- Text files: %d\n" % text_file_count
	report += "- Non-text files: %d\n" % binary_file_count
	report += "- Total size: %s\n" % format_size(total_size)
	report += "- Detected references: %d\n" % dependencies.size()
	report += "- Missing references: %d\n" % missing_references.size()
	report += "- Duplicate classes: %d\n" % duplicate_classes.size()
	report += "- Analyzed scripts: %d\n" % script_information.size()
	report += "- Analyzed scenes: %d\n" % scene_information.size()
	report += "- Unreadable files: %d\n" % unreadable_files.size()
	report += "- Detected internal function calls: %d\n" % internal_function_call_count
	report += "- Detected receiver method calls: %d\n" % receiver_function_call_count
	report += "- Resolved cross-script calls: %d\n" % resolved_cross_script_call_count
	report += "- Unresolved receiver calls: %d\n" % unresolved_cross_script_call_count
	report += "- Script relationships: %d\n" % script_relationships.size()
	report += "- Excluded directories: %s\n" % str(EXCLUDED_DIRS)


# ==================================================
# UTILITIES
# ==================================================

func get_file_category(path: String) -> String:
	var extension := path.get_extension().to_lower()

	for category in CATEGORY_EXTENSIONS:
		if CATEGORY_EXTENSIONS[category].has(extension):
			return category

	return "Other"


func format_size(bytes: int) -> String:
	if bytes < 1024:
		return "%d B" % bytes

	if bytes < 1024 * 1024:
		return "%.2f KB" % (float(bytes) / 1024.0)

	if bytes < 1024 * 1024 * 1024:
		return "%.2f MB" % (float(bytes) / (1024.0 * 1024.0))

	return "%.2f GB" % (
		float(bytes) / (1024.0 * 1024.0 * 1024.0)
	)
````

### FILE: `res://addons/zombiegarden_developer_tools/modules/project_scanner.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://bkpfspf8ytxu8
```

### FILE: `res://addons/zombiegarden_developer_tools/modules/project_scanner_backup.gd`

- Category: Scripts
- Size: 21.11 KB

````text
extends RefCounted

const REPORT_PATH := "res://ZombieGarden_Project_Report.md"

const EXCLUDED_DIRS := [
	".godot",
	".git",
	".import",
	"__pycache__"
]

const TEXT_EXTENSIONS := [
	"gd", "uid", "tscn", "tres", "godot", "cfg",
	"json", "md", "txt", "shader", "gdshader",
	"cs", "xml", "csv", "toml", "yaml", "yml",
	"import"
]

const CATEGORY_EXTENSIONS := {
	"Scripts": ["gd", "cs"],
	"Scenes": ["tscn", "scn"],
	"Resources": ["tres", "res"],
	"Textures": ["png", "jpg", "jpeg", "webp", "svg", "bmp", "tga", "exr", "hdr"],
	"Audio": ["wav", "ogg", "mp3", "flac"],
	"3D Models": ["glb", "gltf", "obj", "fbx", "dae", "blend"],
	"Materials": ["material", "mat"],
	"Shaders": ["shader", "gdshader"],
	"Fonts": ["ttf", "otf", "woff", "woff2"],
	"Data": ["json", "csv", "toml", "yaml", "yml", "cfg", "godot", "uid", "import"],
	"Documents": ["md", "txt", "xml"],
	"Archives": ["zip", "7z", "rar", "tar", "gz"]
}

var all_files: Array[String] = []
var unreadable_files: Array[String] = []
var missing_references: Array[Dictionary] = []
var dependencies: Array[Dictionary] = []
var script_information: Array[Dictionary] = []
var internal_function_call_count := 0
var receiver_function_call_count := 0
var duplicate_classes: Array[String] = []
var scene_information: Array[Dictionary] = []

var report := ""

var text_file_count := 0
var binary_file_count := 0
var total_size := 0

var category_counts: Dictionary = {}
var class_registry: Dictionary = {}


func scan_project() -> void:
	all_files.clear()
	unreadable_files.clear()
	missing_references.clear()
	dependencies.clear()
	script_information.clear()
	internal_function_call_count = 0
	receiver_function_call_count = 0
	duplicate_classes.clear()
	scene_information.clear()

	report = ""
	text_file_count = 0
	binary_file_count = 0
	total_size = 0

	category_counts.clear()
	class_registry.clear()

	print("=== ZOMBIE GARDEN PROJECT ANALYZER ===")
	print("Dang quet project...")

	scan_directory("res://")
	all_files.sort()

	analyze_project_files()
	generate_report()
	save_report()


func save_report() -> void:
	var file := FileAccess.open(REPORT_PATH, FileAccess.WRITE)

	if file == null:
		push_error(
			"Khong the tao Project Report! Error: %s"
			% error_string(FileAccess.get_open_error())
		)
		return

	file.store_string(report)
	file.close()

	print("Phan tich hoan tat!")
	print("Tong so file: ", all_files.size())
	print("File van ban: ", text_file_count)
	print("File tai nguyen: ", binary_file_count)
	print("Tham chieu bi thieu: ", missing_references.size())
	print("Class trung ten: ", duplicate_classes.size())
	print("Scene da phan tich: ", scene_information.size())
	print("File khong doc duoc: ", unreadable_files.size())
	print("Bao cao: ", REPORT_PATH)


func scan_directory(path: String) -> void:
	var dir := DirAccess.open(path)

	if dir == null:
		push_warning("Khong the truy cap: " + path)
		return

	dir.list_dir_begin()

	var entry := dir.get_next()

	while entry != "":
		if entry.begins_with("."):
			entry = dir.get_next()
			continue

		var full_path := path.path_join(entry)

		if dir.current_is_dir():
			if not EXCLUDED_DIRS.has(entry):
				scan_directory(full_path)
		else:
			if full_path != REPORT_PATH:
				all_files.append(full_path)

		entry = dir.get_next()

	dir.list_dir_end()


func analyze_project_files() -> void:
	for path in all_files:
		var size := FileAccess.get_size(path)
		total_size += size

		var category := get_file_category(path)
		category_counts[category] = int(
			category_counts.get(category, 0)
		) + 1

		if TEXT_EXTENSIONS.has(path.get_extension().to_lower()):
			text_file_count += 1
		else:
			binary_file_count += 1

		if path.get_extension().to_lower() in [
			"gd", "tscn", "tres", "godot", "cfg"
		]:
			analyze_text_file(path)

	check_duplicate_classes()


func analyze_text_file(path: String) -> void:
	var file := FileAccess.open(path, FileAccess.READ)

	if file == null:
		record_unreadable_file(path)
		return

	var content := file.get_as_text()
	var read_error := file.get_error()
	file.close()

	if read_error != OK and read_error != ERR_FILE_EOF:
		record_unreadable_file(path)
		return

	var extension := path.get_extension().to_lower()

	if extension == "gd":
		analyze_script(path, content)

	if extension == "tscn":
		analyze_scene(path, content)

	analyze_references(path, content)


func record_unreadable_file(path: String) -> void:
	if not unreadable_files.has(path):
		unreadable_files.append(path)

	push_warning("Khong doc duoc file: " + path)


func analyze_script(path: String, content: String) -> void:
	var info := {
		"path": path,
		"class_name": "",
		"extends": "",
		"signals": [],
		"exports": [],
		"functions": [],
		"internal_calls": [],
		"receiver_calls": []
	}

	var class_regex := RegEx.new()
	class_regex.compile("(?m)^\\s*class_name\\s+([A-Za-z0-9_]+)")

	var class_match := class_regex.search(content)

	if class_match != null:
		var class_name_found := class_match.get_string(1)
		info["class_name"] = class_name_found

		if not class_registry.has(class_name_found):
			class_registry[class_name_found] = []

		class_registry[class_name_found].append(path)

	var extends_regex := RegEx.new()
	extends_regex.compile("(?m)^\\s*extends\\s+([^\\n]+)")

	var extends_match := extends_regex.search(content)

	if extends_match != null:
		info["extends"] = extends_match.get_string(1).strip_edges()

	var signal_regex := RegEx.new()
	signal_regex.compile("(?m)^\\s*signal\\s+([A-Za-z0-9_]+)")

	for result in signal_regex.search_all(content):
		info["signals"].append(result.get_string(1))

	var export_regex := RegEx.new()
	export_regex.compile("(?m)^\\s*@export[^\\n]*")

	for result in export_regex.search_all(content):
		info["exports"].append(result.get_string(0).strip_edges())

	analyze_script_functions(content, info)
	script_information.append(info)


func analyze_script_functions(content: String, info: Dictionary) -> void:
	var function_regex := RegEx.new()
	function_regex.compile("^\\s*(?:static\\s+)?func\\s+([A-Za-z_][A-Za-z0-9_]*)\\s*\\(")

	var function_names: Array[String] = []
	var lines := content.split("\n")

	for index in range(lines.size()):
		var result := function_regex.search(lines[index])

		if result == null:
			continue

		var function_name := result.get_string(1)
		function_names.append(function_name)
		info["functions"].append({
			"name": function_name,
			"line": index + 1
		})

	var direct_call_regex := RegEx.new()
	direct_call_regex.compile("(?<![A-Za-z0-9_.])([A-Za-z_][A-Za-z0-9_]*)\\s*\\(")

	var receiver_call_regex := RegEx.new()
	receiver_call_regex.compile("([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*\\(")

	var current_function := "<outside_function>"

	for index in range(lines.size()):
		var source_line: String = lines[index]
		var declaration_match := function_regex.search(source_line)

		if not source_line.strip_edges().is_empty() \
		and not source_line.begins_with(" ") \
		and not source_line.begins_with("\t") \
		and declaration_match == null:
			current_function = "<script_scope>"

		if declaration_match != null:
			current_function = declaration_match.get_string(1)
			continue

		var comment_position := source_line.find("#")
		if comment_position >= 0:
			source_line = source_line.substr(0, comment_position)

		for receiver_match in receiver_call_regex.search_all(source_line):
			info["receiver_calls"].append({
				"from": current_function,
				"receiver": receiver_match.get_string(1),
				"method": receiver_match.get_string(2),
				"line": index + 1
			})

		for direct_match in direct_call_regex.search_all(source_line):
			var called_name := direct_match.get_string(1)
			if function_names.has(called_name):
				info["internal_calls"].append({
					"from": current_function,
					"to": called_name,
					"line": index + 1
				})


# ==================================================
# SCENE ANALYZER
# ==================================================

func analyze_scene(scene_path: String, content: String) -> void:
	var external_resources: Dictionary = {}
	var nodes: Array[Dictionary] = []

	var ext_regex := RegEx.new()
	ext_regex.compile("(?m)^\\[ext_resource\\s+([^\\]]+)\\]")

	for result in ext_regex.search_all(content):
		var attributes := result.get_string(1)

		var resource_id := extract_attribute(attributes, "id")
		var resource_path := extract_attribute(attributes, "path")
		var resource_type := extract_attribute(attributes, "type")

		if resource_id != "" and resource_path != "":
			external_resources[resource_id] = {
				"path": resource_path,
				"type": resource_type
			}

	var current_node: Dictionary = {}

	for line in content.split("\n"):
		if line.begins_with("[node "):
			if not current_node.is_empty():
				finalize_scene_node(
					current_node,
					external_resources,
					nodes
				)

			var header := line.trim_prefix("[node ").trim_suffix("]")

			var node_name := extract_attribute(header, "name")
			var node_type := extract_attribute(header, "type")
			var node_parent := extract_attribute(header, "parent")

			if node_parent == "":
				node_parent = "."

			var node_path := node_name

			if node_parent != ".":
				node_path = node_parent + "/" + node_name

			var instance_regex := RegEx.new()
			instance_regex.compile(
				"(?:^|\\s)instance\\s*=\\s*ExtResource\\(\"([^\"]+)\"\\)"
			)

			var instance_match := instance_regex.search(header)
			var instance_id := ""

			if instance_match != null:
				instance_id = instance_match.get_string(1)

			current_node = {
				"name": node_name,
				"type": node_type,
				"parent": node_parent,
				"path": node_path,
				"script_id": "",
				"instance_id": instance_id
			}

		elif not current_node.is_empty():
			var clean_line := line.strip_edges()

			var script_regex := RegEx.new()
			script_regex.compile(
				"^script\\s*=\\s*ExtResource\\(\"([^\"]+)\"\\)"
			)

			var script_match := script_regex.search(clean_line)

			if script_match != null:
				current_node["script_id"] = script_match.get_string(1)

	if not current_node.is_empty():
		finalize_scene_node(
			current_node,
			external_resources,
			nodes
		)

	scene_information.append({
		"path": scene_path,
		"nodes": nodes,
		"node_count": nodes.size()
	})


func finalize_scene_node(
	node: Dictionary,
	external_resources: Dictionary,
	nodes: Array[Dictionary]
) -> void:
	var script_id: String = node.get("script_id", "")
	var instance_id: String = node.get("instance_id", "")

	var script_path := ""
	var instance_path := ""

	if external_resources.has(script_id):
		script_path = external_resources[script_id].get("path", "")

	if external_resources.has(instance_id):
		instance_path = external_resources[instance_id].get("path", "")

	node["script_path"] = script_path
	node["instance_path"] = instance_path

	if node["type"] == "" and instance_path != "":
		node["type"] = "PackedScene"

	nodes.append(node)


func extract_attribute(
	source: String,
	attribute_name: String
) -> String:
	var regex := RegEx.new()

	regex.compile(
		"(?:^|\\s)" + attribute_name + "=\\\"([^\\\"]*)\\\""
	)

	var result := regex.search(source)

	if result == null:
		return ""

	return result.get_string(1)


# ==================================================
# DEPENDENCY ANALYZER
# ==================================================

func analyze_references(source_path: String, content: String) -> void:
	var reference_regex := RegEx.new()
	reference_regex.compile(
		"(?:preload|load)\\s*\\(\\s*[\\\"']([^\\\"']+)[\\\"']\\s*\\)"
	)

	for result in reference_regex.search_all(content):
		register_reference(
			source_path,
			result.get_string(1),
			"load/preload"
		)

	if source_path.get_extension().to_lower() in ["tscn", "tres"]:
		var resource_regex := RegEx.new()
		resource_regex.compile("path=\\\"([^\\\"]+)\\\"")

		for result in resource_regex.search_all(content):
			register_reference(
				source_path,
				result.get_string(1),
				"scene/resource"
			)


func register_reference(
	source_path: String,
	target_path: String,
	reference_type: String
) -> void:
	if not target_path.begins_with("res://"):
		return

	var dependency := {
		"source": source_path,
		"target": target_path,
		"type": reference_type
	}

	dependencies.append(dependency)

	if not FileAccess.file_exists(target_path) \
	and not ResourceLoader.exists(target_path):
		missing_references.append(dependency)


func check_duplicate_classes() -> void:
	for class_name_found in class_registry:
		var paths: Array = class_registry[class_name_found]

		if paths.size() > 1:
			duplicate_classes.append(
				"%s: %s" % [
					class_name_found,
					", ".join(paths)
				]
			)


# ==================================================
# REPORT GENERATION
# ==================================================

func generate_report() -> void:
	var version_info := Engine.get_version_info()

	var version_string := "%s.%s.%s" % [
		version_info.get("major", 0),
		version_info.get("minor", 0),
		version_info.get("patch", 0)
	]

	report += "# ZOMBIE GARDEN - PROJECT ANALYSIS REPORT\n\n"
	report += "Generated automatically by ZombieGarden Developer Tools.\n\n"

	append_project_information(version_string)
	append_category_summary()
	append_project_structure()
	append_resource_details()
	append_project_configuration()
	append_system_analysis()
	append_scene_analysis()
	append_dependency_analysis()
	append_error_analysis()
	append_source_contents()
	append_unreadable_files()
	append_scan_summary()


func append_project_information(version_string: String) -> void:
	report += "## 1. PROJECT INFORMATION\n\n"
	report += "- Engine: Godot %s\n" % version_string
	report += "- Project path: `res://`\n"
	report += "- Total files: %d\n" % all_files.size()
	report += "- Total size: %s\n" % format_size(total_size)
	report += "- Text files: %d\n" % text_file_count
	report += "- Non-text files: %d\n\n" % binary_file_count


func append_category_summary() -> void:
	report += "## 2. FILE CATEGORY SUMMARY\n\n"

	for category in CATEGORY_EXTENSIONS:
		var count := int(category_counts.get(category, 0))

		report += "- %s: %d\n" % [
			category,
			count
		]

	report += "- Other: %d\n\n" % int(category_counts.get("Other", 0))


func append_project_structure() -> void:
	report += "## 3. PROJECT FILE STRUCTURE\n\n"

	for path in all_files:
		report += "- `%s` — %s — %s\n" % [
			path,
			get_file_category(path),
			format_size(FileAccess.get_size(path))
		]

	report += "\n"


func append_resource_details() -> void:
	report += "## 4. RESOURCE DETAILS\n\n"

	for path in all_files:
		var extension := path.get_extension().to_lower()

		if TEXT_EXTENSIONS.has(extension):
			continue

		var resource_type := ResourceLoader.get_resource_type(path)

		if resource_type.is_empty():
			resource_type = "Unknown / External file"

		report += "### %s\n\n" % path
		report += "- Category: %s\n" % get_file_category(path)
		report += "- Extension: %s\n" % extension
		report += "- Size: %s\n" % format_size(FileAccess.get_size(path))
		report += "- Resource type: `%s`\n\n" % resource_type


func append_project_configuration() -> void:
	report += "## 5. PROJECT CONFIGURATION\n\n"

	var config := ConfigFile.new()
	var error := config.load("res://project.godot")

	if error != OK:
		report += "Khong doc duoc project.godot.\n\n"
		return

	var main_scene := config.get_value(
		"application",
		"run/main_scene",
		"Not configured"
	)

	report += "### Main Scene\n\n"
	report += "- %s\n\n" % str(main_scene)

	report += "### Autoload\n\n"

	if config.has_section("autoload"):
		for key in config.get_section_keys("autoload"):
			var value = config.get_value("autoload", key)
			report += "- **%s**: `%s`\n" % [key, str(value)]
	else:
		report += "Khong co Autoload.\n"

	report += "\n"


func append_system_analysis() -> void:
	report += "## 6. SCRIPT ANALYSIS\n\n"

	for info in script_information:
		report += "### %s\n\n" % info["path"]

		if info["class_name"] != "":
			report += "- Class name: `%s`\n" % info["class_name"]

		if info["extends"] != "":
			report += "- Extends: `%s`\n" % info["extends"]

		report += "- Signals: %s\n" % str(info["signals"])
		report += "- Export variables: %s\n" % str(info["exports"])
		report += "- Detected functions: %d\n\n" % info["functions"].size()

		if not info["functions"].is_empty():
			report += "#### Function List\n\n"
			for function_info in info["functions"]:
				report += "- `%s()` — line %d\n" % [
					function_info["name"],
					function_info["line"]
				]
			report += "\n"

		if not info["internal_calls"].is_empty():
			report += "#### Resolved Calls Within This Script\n\n"
			for call_info in info["internal_calls"]:
				report += "- `%s()` → `%s()` — line %d\n" % [
					call_info["from"],
					call_info["to"],
					call_info["line"]
				]
			report += "\n"

		if not info["receiver_calls"].is_empty():
			report += "#### Receiver Method Calls (Unresolved)\n\n"
			for call_info in info["receiver_calls"]:
				report += "- `%s()` → `%s.%s()` — line %d\n" % [
					call_info["from"],
					call_info["receiver"],
					call_info["method"],
					call_info["line"]
				]
			report += "\n"

		internal_function_call_count += info["internal_calls"].size()
		receiver_function_call_count += info["receiver_calls"].size()


func append_scene_analysis() -> void:
	report += "## 7. SCENE & NODE ANALYSIS\n\n"
	report += "- Total analyzed scenes: %d\n\n" % scene_information.size()

	for scene in scene_information:
		report += "### SCENE: `%s`\n\n" % scene["path"]
		report += "- Total Nodes: %d\n\n" % scene["node_count"]

		if scene["nodes"].is_empty():
			report += "No nodes detected.\n\n"
			continue

		report += "| Node Path | Type | Attached Script | Instanced Scene |\n"
		report += "|---|---|---|---|\n"

		for node in scene["nodes"]:
			var script_path: String = node["script_path"]
			var instance_path: String = node["instance_path"]

			if script_path == "":
				script_path = "-"

			if instance_path == "":
				instance_path = "-"

			report += "| `%s` | `%s` | `%s` | `%s` |\n" % [
				node["path"],
				node["type"],
				script_path,
				instance_path
			]

		report += "\n"


func append_dependency_analysis() -> void:
	report += "## 8. DEPENDENCY ANALYSIS\n\n"
	report += "- Total detected references: %d\n\n" % dependencies.size()

	for dependency in dependencies:
		report += "- `%s` → `%s` (%s)\n" % [
			dependency["source"],
			dependency["target"],
			dependency["type"]
		]

	report += "\n"


func append_error_analysis() -> void:
	report += "## 9. ANALYSIS WARNINGS\n\n"
	report += "### Missing References\n\n"

	if missing_references.is_empty():
		report += "Khong phat hien tham chieu res:// bi thieu.\n\n"
	else:
		for item in missing_references:
			report += "- `%s` tham chieu den `%s`\n" % [
				item["source"],
				item["target"]
			]

		report += "\n"

	report += "### Duplicate Class Names\n\n"

	if duplicate_classes.is_empty():
		report += "Khong phat hien class_name trung ten.\n\n"
	else:
		for item in duplicate_classes:
			report += "- %s\n" % item

		report += "\n"


func append_source_contents() -> void:
	report += "## 10. SOURCE FILE CONTENTS\n\n"

	for path in all_files:
		if not TEXT_EXTENSIONS.has(path.get_extension().to_lower()):
			continue

		var file := FileAccess.open(path, FileAccess.READ)

		if file == null:
			record_unreadable_file(path)
			continue

		var content := file.get_as_text()
		var read_error := file.get_error()
		file.close()

		if read_error != OK and read_error != ERR_FILE_EOF:
			record_unreadable_file(path)
			continue

		report += "### FILE: `%s`\n\n" % path
		report += "- Category: %s\n" % get_file_category(path)
		report += "- Size: %s\n\n" % format_size(FileAccess.get_size(path))

		var fence := "```"

		while content.contains(fence):
			fence += "`"

		report += fence + "text\n"
		report += content

		if not content.ends_with("\n"):
			report += "\n"

		report += fence + "\n\n"


func append_unreadable_files() -> void:
	report += "## 11. UNREADABLE FILES\n\n"

	if unreadable_files.is_empty():
		report += "All analyzed files were read successfully.\n\n"
		return

	for path in unreadable_files:
		report += "- `%s`\n" % path

	report += "\n"


func append_scan_summary() -> void:
	report += "## 12. ANALYSIS SUMMARY\n\n"
	report += "- Total files: %d\n" % all_files.size()
	report += "- Text files: %d\n" % text_file_count
	report += "- Non-text files: %d\n" % binary_file_count
	report += "- Total size: %s\n" % format_size(total_size)
	report += "- Detected references: %d\n" % dependencies.size()
	report += "- Missing references: %d\n" % missing_references.size()
	report += "- Duplicate classes: %d\n" % duplicate_classes.size()
	report += "- Analyzed scenes: %d\n" % scene_information.size()
	report += "- Unreadable files: %d\n" % unreadable_files.size()
	report += "- Detected internal function calls: %d\n" % internal_function_call_count
	report += "- Detected receiver method calls (unresolved): %d\n" % receiver_function_call_count
	report += "- Excluded directories: %s\n" % str(EXCLUDED_DIRS)


# ==================================================
# UTILITIES
# ==================================================

func get_file_category(path: String) -> String:
	var extension := path.get_extension().to_lower()

	for category in CATEGORY_EXTENSIONS:
		if CATEGORY_EXTENSIONS[category].has(extension):
			return category

	return "Other"


func format_size(bytes: int) -> String:
	if bytes < 1024:
		return "%d B" % bytes

	if bytes < 1024 * 1024:
		return "%.2f KB" % (float(bytes) / 1024.0)

	if bytes < 1024 * 1024 * 1024:
		return "%.2f MB" % (float(bytes) / (1024.0 * 1024.0))

	return "%.2f GB" % (
		float(bytes) / (1024.0 * 1024.0 * 1024.0)
	)
````

### FILE: `res://addons/zombiegarden_developer_tools/modules/project_scanner_backup.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://bfjl2qm3bp8ot
```

### FILE: `res://addons/zombiegarden_developer_tools/plugin.cfg`

- Category: Data
- Size: 160 B

```text

[plugin]

name="ZombieGarden Developer Tools"
description="Developer toolkit for ZombieGarden project."
author="ZombieGarden"
version="1.0"
script="plugin.gd"
```

### FILE: `res://addons/zombiegarden_developer_tools/plugin.gd`

- Category: Scripts
- Size: 1.37 KB

```text

@tool
extends EditorPlugin

const ProjectScanner = preload(
	"res://addons/zombiegarden_developer_tools/modules/project_scanner.gd"
)

var tools_panel: VBoxContainer


func _enter_tree() -> void:
	_create_tools_panel()


func _exit_tree() -> void:
	if tools_panel:
		remove_control_from_docks(tools_panel)
		tools_panel.queue_free()
		tools_panel = null


func _create_tools_panel() -> void:
	tools_panel = VBoxContainer.new()
	tools_panel.name = "ZombieGarden Tools"
	tools_panel.custom_minimum_size = Vector2(220, 300)

	var title := Label.new()
	title.text = "ZOMBIE GARDEN TOOLS"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tools_panel.add_child(title)

	tools_panel.add_child(HSeparator.new())

	_create_button("Scene Generator")
	_create_button("UI Generator")
	_create_button("Scan Project", _on_scan_project_pressed)
	_create_button("Project Validator")
	_create_button("Project Utilities")

	add_control_to_dock(DOCK_SLOT_LEFT_UL, tools_panel)


func _create_button(
	button_text: String,
	callback: Callable = Callable()
) -> void:
	var button := Button.new()
	button.text = button_text
	button.custom_minimum_size = Vector2(0, 35)

	if callback.is_valid():
		button.pressed.connect(callback)

	tools_panel.add_child(button)


func _on_scan_project_pressed() -> void:
	var scanner = ProjectScanner.new()
	scanner.scan_project()

	print("ZombieGarden: Project Scanner finished.")
```

### FILE: `res://addons/zombiegarden_developer_tools/plugin.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://batv7rhc3x105
```

### FILE: `res://biome_generator.gd`

- Category: Scripts
- Size: 3.35 KB

```text

extends Node

enum Biome {
	GRASSLAND,
	FOREST,
	MOUNTAIN,
	SWAMP
}

var biome_seed: int = 12345

var temperature_noise := FastNoiseLite.new()
var moisture_noise := FastNoiseLite.new()


# ==========================================
# KHOI TAO
# ==========================================

func setup(seed_value: int) -> void:
	biome_seed = seed_value

	temperature_noise.seed = biome_seed + 3000
	temperature_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	temperature_noise.frequency = 0.0025
	temperature_noise.fractal_octaves = 3
	temperature_noise.fractal_gain = 0.5

	moisture_noise.seed = biome_seed + 4000
	moisture_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	moisture_noise.frequency = 0.003
	moisture_noise.fractal_octaves = 3
	moisture_noise.fractal_gain = 0.5


# ==========================================
# NHIET DO VA DO AM
# ==========================================

func get_temperature(x: float, z: float, height: float) -> float:
	var temperature: float = temperature_noise.get_noise_2d(x, z)

	temperature -= maxf(0.0, height - 40.0) * 0.008

	return temperature


func get_moisture(x: float, z: float) -> float:
	return moisture_noise.get_noise_2d(x, z)


# ==========================================
# PHAN LOAI BIOME CHINH
# ==========================================

func get_biome(x: float, z: float, height: float) -> int:
	var temperature: float = get_temperature(x, z, height)
	var moisture: float = get_moisture(x, z)

	if height > 65.0:
		return Biome.MOUNTAIN

	if moisture > 0.30 and height < 18.0:
		return Biome.SWAMP

	var forest_signal: float = moisture - temperature * 0.15

	if forest_signal > -0.05:
		return Biome.FOREST

	return Biome.GRASSLAND


# ==========================================
# PHOI MAU BIOME MEM
# ==========================================

func get_biome_color(x: float, z: float, height: float) -> Color:
	var temperature: float = get_temperature(x, z, height)
	var moisture: float = get_moisture(x, z)

	# Mau co ban cua tung biome
	var grass_color := Color(0.38, 0.68, 0.24)
	var forest_color := Color(0.075, 0.30, 0.105)
	var mountain_color := Color(0.43, 0.44, 0.43)
	var swamp_color := Color(0.25, 0.34, 0.12)

	# --------------------------------------
	# 1. GRASSLAND VA FOREST
	# --------------------------------------

	var forest_signal: float = moisture - temperature * 0.15

	var forest_weight: float = smooth_range(
		forest_signal,
		-0.20,
		0.12
	)

	var result: Color = grass_color.lerp(
		forest_color,
		forest_weight
	)

	# --------------------------------------
	# 2. SWAMP
	# --------------------------------------

	var swamp_weight: float = smooth_range(
		moisture,
		0.20,
		0.60
	)

	# Dam lay chu yeu xuat hien o vung thap
	var lowland_weight: float = 1.0 - smooth_range(
		height,
		8.0,
		24.0
	)

	swamp_weight *= lowland_weight

	result = result.lerp(
		swamp_color,
		swamp_weight
	)

	# --------------------------------------
	# 3. MOUNTAIN
	# --------------------------------------

	var mountain_weight: float = smooth_range(
		height,
		42.0,
		70.0
	)

	result = result.lerp(
		mountain_color,
		mountain_weight
	)

	return result


# ==========================================
# NOI SUY SMOOTH
# ==========================================

func smooth_range(
	value: float,
	edge0: float,
	edge1: float
) -> float:

	var t: float = clampf(
		(value - edge0) / (edge1 - edge0),
		0.0,
		1.0
	)

	return t * t * (3.0 - 2.0 * t)
```

### FILE: `res://biome_generator.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://bs63pytputqqt
```

### FILE: `res://developer_tools/TestGeneratedScene.tscn`

- Category: Scenes
- Size: 306 B

```text
[gd_scene format=3 uid="uid://siju0bbynu5"]

[sub_resource type="BoxMesh" id="BoxMesh_5jnkh"]
size = Vector3(2, 2, 2)

[node name="TestGeneratedScene" type="Node3D" unique_id=1975273669]

[node name="GeneratedCube" type="MeshInstance3D" parent="." unique_id=2127878799]
mesh = SubResource("BoxMesh_5jnkh")
```

### FILE: `res://developer_tools/TestGeneratedUI.tscn`

- Category: Scenes
- Size: 1.11 KB

```text
[gd_scene format=3 uid="uid://jl64jluxbpvi"]

[node name="GeneratedUI" type="Control" unique_id=947109559]
layout_mode = 3
anchors_preset = 15
anchor_right = 1.0
anchor_bottom = 1.0
grow_horizontal = 2
grow_vertical = 2

[node name="MainPanel" type="PanelContainer" parent="." unique_id=1365891443]
custom_minimum_size = Vector2(350, 220)
layout_mode = 0
offset_left = 450.0
offset_top = 250.0
offset_right = 450.0
offset_bottom = 250.0

[node name="Content" type="VBoxContainer" parent="MainPanel" unique_id=85930704]
layout_mode = 2
theme_override_constants/separation = 15

[node name="Title" type="Label" parent="MainPanel/Content" unique_id=366698734]
layout_mode = 2
theme_override_font_sizes/font_size = 24
text = "ZOMBIE GARDEN"
horizontal_alignment = 1

[node name="Description" type="Label" parent="MainPanel/Content" unique_id=466982470]
layout_mode = 2
theme_override_font_sizes/font_size = 14
text = "Developer Tools - UI Generator"
horizontal_alignment = 1

[node name="StartButton" type="Button" parent="MainPanel/Content" unique_id=1460358687]
custom_minimum_size = Vector2(0, 45)
layout_mode = 2
text = "START GAME"
```

### FILE: `res://developer_tools/TestInspectorScene.tscn`

- Category: Scenes
- Size: 545 B

```text
[gd_scene format=3 uid="uid://bsgpkqgw17uo2"]

[node name="TestInspectorScene" type="Node3D" unique_id=550346518]

[node name="MainLight" type="DirectionalLight3D" parent="." unique_id=289252006]
transform = Transform3D(0.8660254, -0.35355338, 0.35355338, 0, 0.70710677, 0.70710677, -0.5, -0.6123724, 0.6123724, 0, 0, 0)
light_energy = 1.5
shadow_enabled = true

[node name="MainCamera" type="Camera3D" parent="." unique_id=794308375]
transform = Transform3D(1, 0, 0, 0, 0.9659258, 0.25881904, 0, -0.25881904, 0.9659258, 0, 3, 8)
current = true
```

### FILE: `res://developer_tools/editor/developer_tools.gd`

- Category: Scripts
- Size: 2.75 KB

````text

@tool
extends EditorScript


const REPORT_PATH := "res://ZombieGarden_Project_Report.md"

# Các thư mục không cần quét
const EXCLUDED_DIRS := [
	".godot",
	".git",
	".import",
	"__pycache__"
]

# Các định dạng văn bản cần thu thập nội dung
const TEXT_EXTENSIONS := [
	"gd",
	"tscn",
	"tres",
	"godot",
	"cfg",
	"json",
	"md",
	"txt",
	"shader",
	"gdshader"
]


var all_files: Array[String] = []
var report := ""


func _run() -> void:
	all_files.clear()
	report = ""

	print("====================================")
	print("ZOMBIEGARDEN PROJECT SCANNER")
	print("Scanning project...")
	print("====================================")

	scan_directory("res://")

	all_files.sort()

	generate_report()

	var file := FileAccess.open(REPORT_PATH, FileAccess.WRITE)

	if file == null:
		push_error("Không thể tạo Project Report!")
		return

	file.store_string(report)
	file.close()

	print(" ")
	print("PROJECT SCAN COMPLETED!")
	print("Files found: ", all_files.size())
	print("Report saved: ", REPORT_PATH)
	print("====================================")


# ==========================================
# SCAN DIRECTORY
# ==========================================

func scan_directory(path: String) -> void:
	var dir := DirAccess.open(path)

	if dir == null:
		return

	dir.list_dir_begin()

	var entry := dir.get_next()

	while entry != "":
		if entry.begins_with("."):
			entry = dir.get_next()
			continue

		var full_path := path.path_join(entry)

		if dir.current_is_dir():
			if not EXCLUDED_DIRS.has(entry):
				scan_directory(full_path)
		else:
			all_files.append(full_path)

		entry = dir.get_next()

	dir.list_dir_end()


# ==========================================
# GENERATE REPORT
# ==========================================

func generate_report() -> void:
	report += "# ZOMBIEGARDEN PROJECT REPORT\n\n"

	report += "Generated automatically by Developer Tools.\n\n"

	report += "## 1. PROJECT OVERVIEW\n\n"
	report += "- Total files: " + str(all_files.size()) + "\n"
	report += "- Godot version: " + str(Engine.get_version_info()) + "\n\n"

	report += "## 2. PROJECT STRUCTURE\n\n"
	report += "```text\n"

	for path in all_files:
		report += path.replace("res://", "") + "\n"

	report += "```\n\n"

	report += "## 3. SOURCE FILE CONTENTS\n\n"

	for path in all_files:
		var extension := path.get_extension().to_lower()

		if TEXT_EXTENSIONS.has(extension):
			append_file_content(path)

	report += "\n## 4. END OF REPORT\n"


# ==========================================
# APPEND FILE CONTENT
# ==========================================

func append_file_content(path: String) -> void:
	var content := FileAccess.get_file_as_string(path)

	report += "### FILE: " + path + "\n\n"
	report += "```text\n"
	report += content
	report += "\n```\n\n"

	print("Scanned: ", path)
````

### FILE: `res://developer_tools/editor/developer_tools.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://p4b4busnl4de
```

### FILE: `res://grass_generator.gd`

- Category: Scripts
- Size: 5.67 KB

```text

extends Node3D

var island_generator: Object
var biome_generator: Object

var world_seed: int = 12345
var map_size: float = 1024.0

var rng := RandomNumberGenerator.new()

@export var grass_attempts: int = 24000

var grass_mesh: ArrayMesh
var grass_materials: Array[StandardMaterial3D] = []


func setup(
	island: Object,
	biome: Object,
	seed_value: int,
	world_size: float
) -> void:

	island_generator = island
	biome_generator = biome

	world_seed = seed_value
	map_size = world_size

	rng.seed = world_seed + 6000

	setup_materials()
	setup_grass_mesh()


# ==========================================
# VAT LIEU CO
# ==========================================

func setup_materials() -> void:

	grass_materials.clear()

	grass_materials.append(
		create_material(Color(0.38, 0.72, 0.20))
	)

	grass_materials.append(
		create_material(Color(0.12, 0.38, 0.12))
	)

	grass_materials.append(
		create_material(Color(0.35, 0.48, 0.25))
	)

	grass_materials.append(
		create_material(Color(0.30, 0.39, 0.12))
	)


func create_material(color: Color) -> StandardMaterial3D:

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0
	material.cull_mode = BaseMaterial3D.CULL_DISABLED

	return material


# ==========================================
# TAO MESH BUI CO
# ==========================================

func setup_grass_mesh() -> void:

	var surface := SurfaceTool.new()

	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	add_grass_blade(surface, 0.0)
	add_grass_blade(surface, 45.0)
	add_grass_blade(surface, 90.0)
	add_grass_blade(surface, 135.0)

	surface.generate_normals()

	grass_mesh = surface.commit()


func add_grass_blade(
	surface: SurfaceTool,
	angle_degrees: float
) -> void:

	var angle: float = deg_to_rad(angle_degrees)

	var direction := Vector3(
		cos(angle),
		0.0,
		sin(angle)
	)

	var side := Vector3(
		-direction.z,
		0.0,
		direction.x
	)

	var half_width: float = rng.randf_range(0.09, 0.14)
	var blade_height: float = rng.randf_range(0.75, 1.10)

	var bottom_left := -side * half_width
	var bottom_right := side * half_width

	var bend := direction * rng.randf_range(0.10, 0.20)

	var top_left := bend - side * half_width * 0.25
	var top_right := bend + side * half_width * 0.25

	top_left.y = blade_height
	top_right.y = blade_height * rng.randf_range(0.92, 1.0)

	# Tam giac thu nhat
	surface.set_uv(Vector2(0, 1))
	surface.add_vertex(bottom_left)

	surface.set_uv(Vector2(1, 1))
	surface.add_vertex(bottom_right)

	surface.set_uv(Vector2(1, 0))
	surface.add_vertex(top_right)

	# Tam giac thu hai
	surface.set_uv(Vector2(0, 1))
	surface.add_vertex(bottom_left)

	surface.set_uv(Vector2(1, 0))
	surface.add_vertex(top_right)

	surface.set_uv(Vector2(0, 0))
	surface.add_vertex(top_left)


# ==========================================
# LAY DO CAO BE MAT
# ==========================================

func get_ground_height(x: float, z: float) -> float:

	return float(
		island_generator.call(
			"get_surface_height",
			x,
			z
		)
	)


# ==========================================
# SINH CO
# ==========================================

func generate() -> void:

	var instances_by_biome: Array[Array] = [
		[],
		[],
		[],
		[]
	]

	var spawn_radius: float = map_size * 0.40

	for i in range(grass_attempts):

		var angle: float = rng.randf_range(0.0, TAU)

		var distance: float = sqrt(
			rng.randf()
		) * spawn_radius

		var x: float = cos(angle) * distance
		var z: float = sin(angle) * distance

		# Lay do cao thuc te tren mesh
		var height: float = get_ground_height(x, z)

		# Khong sinh co duoi nuoc hoac bai cat
		if height < 8.0:
			continue

		# Kiem tra do doc bang be mat mesh
		var height_x: float = get_ground_height(
			x + 3.0,
			z
		)

		var height_z: float = get_ground_height(
			x,
			z + 3.0
		)

		if absf(height_x - height) > 5.0:
			continue

		if absf(height_z - height) > 5.0:
			continue

		# Xac dinh biome
		var biome_id: int = int(
			biome_generator.call(
				"get_biome",
				x,
				z,
				height
			)
		)

		if biome_id < 0 or biome_id > 3:
			continue

		if rng.randf() > get_grass_chance(biome_id):
			continue

		# Vi tri chan co
		var position := Vector3(
			x,
			height + 0.025,
			z
		)

		var random_scale: float = rng.randf_range(
			0.80,
			1.40
		)

		var random_rotation: float = rng.randf_range(
			0.0,
			TAU
		)

		var transform := Transform3D(
			Basis(Vector3.UP, random_rotation).scaled(
				Vector3.ONE * random_scale
			),
			position
		)

		instances_by_biome[biome_id].append(transform)

	# Tao MultiMesh theo biome
	var total_grass: int = 0

	for biome_id in range(4):

		var transforms: Array = instances_by_biome[biome_id]

		if transforms.is_empty():
			continue

		create_grass_batch(
			biome_id,
			transforms
		)

		total_grass += transforms.size()

	print("Grass created: ", total_grass, " tufts")


# ==========================================
# MAT DO CO THEO BIOME
# ==========================================

func get_grass_chance(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 0.95

		1: # FOREST
			return 0.72

		2: # MOUNTAIN
			return 0.38

		3: # SWAMP
			return 0.82

	return 0.0


# ==========================================
# TAO MULTIMESH
# ==========================================

func create_grass_batch(
	biome_id: int,
	transforms: Array
) -> void:

	var multimesh := MultiMesh.new()

	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = grass_mesh
	multimesh.instance_count = transforms.size()

	for i in range(transforms.size()):

		multimesh.set_instance_transform(
			i,
			transforms[i]
		)

	var instance := MultiMeshInstance3D.new()

	instance.name = "Grass_Biome_" + str(biome_id)
	instance.multimesh = multimesh
	instance.material_override = grass_materials[biome_id]

	add_child(instance)
```

### FILE: `res://grass_generator.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://btmrh1qwgb8e8
```

### FILE: `res://hotbar_system.gd`

- Category: Scripts
- Size: 1.11 KB

```text

extends RefCounted

const HOTBAR_SIZE: int = 9

var container: RefCounted
var selected_slot: int = 0


func _init(hotbar_container: RefCounted) -> void:
	container = hotbar_container
	print("Hotbar initialized: ", HOTBAR_SIZE, " slots")


func select_slot(slot_index: int) -> bool:
	if slot_index < 0 or slot_index >= HOTBAR_SIZE:
		return false

	selected_slot = slot_index
	print("Hotbar selected: ", selected_slot + 1)

	return true


func select_next() -> void:
	selected_slot = (selected_slot + 1) % HOTBAR_SIZE
	print("Hotbar selected: ", selected_slot + 1)


func select_previous() -> void:
	selected_slot = (selected_slot - 1 + HOTBAR_SIZE) % HOTBAR_SIZE
	print("Hotbar selected: ", selected_slot + 1)


func get_selected_slot() -> Dictionary:
	if container == null:
		return {}

	return container.get_slot(selected_slot)


func get_selected_item() -> Dictionary:
	var slot: Dictionary = get_selected_slot()

	if slot.is_empty() or slot["item_id"] == "":
		return {}

	return slot


func get_selected_slot_index() -> int:
	return selected_slot


func has_selected_item() -> bool:
	return not get_selected_item().is_empty()
```

### FILE: `res://hotbar_system.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://cxrp8pcrbuvns
```

### FILE: `res://icon.svg.import`

- Category: Data
- Size: 1.09 KB

```text
[remap]

importer="texture"
type="CompressedTexture2D"
uid="uid://82ygkh8edanp"
path="res://.godot/imported/icon.svg-218a8f2b3041327d8a5756f3a245f83b.ctex"
metadata={
"vram_texture": false
}

[deps]

source_file="res://icon.svg"
dest_files=["res://.godot/imported/icon.svg-218a8f2b3041327d8a5756f3a245f83b.ctex"]

[params]

compress/mode=0
compress/high_quality=false
compress/high_quality_mode=0
compress/lossy_quality=0.7
compress/uastc_level=0
compress/rdo_quality_loss=0.0
compress/hdr_compression=1
compress/normal_map=0
compress/channel_pack=0
mipmaps/generate=false
mipmaps/limit=-1
mipmaps/preserve_alpha_test_coverage=false
mipmaps/alpha_test_threshold=0.5
roughness/mode=0
roughness/src_normal=""
process/channel_remap/red=0
process/channel_remap/green=1
process/channel_remap/blue=2
process/channel_remap/alpha=3
process/fix_alpha_border=true
process/premult_alpha=false
process/normal_map_invert_y=false
process/hdr_as_srgb=false
process/hdr_clamp_exposure=false
process/size_limit=0
detect_3d/compress_to=1
svg/scale=1.0
editor/scale_with_editor_scale=false
editor/convert_colors_with_editor_theme=false
```

### FILE: `res://inventory_data.gd`

- Category: Scripts
- Size: 3.92 KB

```text

extends RefCounted

const ItemDatabase = preload("res://item_database.gd")

const SLOT_COUNT: int = 36

var slot_count: int = 36
var slots: Array[Dictionary] = []


func _init(size: int = 36) -> void:
	slot_count = maxi(1, size)

	for i in range(slot_count):
		slots.append(create_slot())

	print("Container initialized: ", slot_count, " slots")


# ==========================================
# SLOT DATA
# ==========================================

func create_slot(item_id: String = "", amount: int = 0) -> Dictionary:
	return {
		"item_id": item_id,
		"amount": amount
	}


func is_slot_empty(slot_index: int) -> bool:
	if slot_index < 0 or slot_index >= slot_count:
		return false

	return slots[slot_index]["item_id"] == ""


func get_slot(slot_index: int) -> Dictionary:
	if slot_index < 0 or slot_index >= slot_count:
		return {}

	return slots[slot_index].duplicate(true)


func get_all_slots() -> Array[Dictionary]:
	return slots.duplicate(true)


# ==========================================
# ADD ITEM
# ==========================================

func add_item(item_id: String, amount: int) -> int:
	if not ItemDatabase.has_item(item_id):
		push_warning("Container: Unknown item: " + item_id)
		return amount

	if amount <= 0:
		return 0

	var remaining: int = amount
	var max_stack: int = ItemDatabase.get_max_stack(item_id)

	# Gộp vào các stack cùng loại trước
	for i in range(slot_count):
		if remaining <= 0:
			break

		if slots[i]["item_id"] != item_id:
			continue

		var current_amount: int = slots[i]["amount"]

		if current_amount >= max_stack:
			continue

		var space: int = max_stack - current_amount
		var added: int = mini(space, remaining)

		slots[i]["amount"] += added
		remaining -= added

	# Tạo stack mới nếu còn vật phẩm
	for i in range(slot_count):
		if remaining <= 0:
			break

		if not is_slot_empty(i):
			continue

		var added: int = mini(max_stack, remaining)

		slots[i] = create_slot(item_id, added)
		remaining -= added

	var added_total: int = amount - remaining

	if added_total > 0:
		print("Added ", added_total, " ", item_id)

	if remaining > 0:
		print("Container full! Remaining: ", remaining)

	return remaining


# ==========================================
# REMOVE ITEM
# ==========================================

func remove_item(item_id: String, amount: int) -> bool:
	if amount <= 0:
		return false

	if get_item_count(item_id) < amount:
		return false

	var remaining: int = amount

	for i in range(slot_count):
		if remaining <= 0:
			break

		if slots[i]["item_id"] != item_id:
			continue

		var available: int = slots[i]["amount"]
		var removed: int = mini(available, remaining)

		slots[i]["amount"] -= removed
		remaining -= removed

		if slots[i]["amount"] <= 0:
			slots[i] = create_slot()

	print("Removed ", amount, " ", item_id)

	return true


# ==========================================
# ITEM QUANTITY
# ==========================================

func get_item_count(item_id: String) -> int:
	var total: int = 0

	for slot in slots:
		if slot["item_id"] == item_id:
			total += slot["amount"]

	return total


# ==========================================
# CONTAINER STATE
# ==========================================

func has_empty_slot() -> bool:
	for i in range(slot_count):
		if is_slot_empty(i):
			return true

	return false


func is_full() -> bool:
	return not has_empty_slot()


func clear_container() -> void:
	for i in range(slot_count):
		slots[i] = create_slot()

	print("Container cleared!")


# ==========================================
# SLOT SWAP
# ==========================================

func swap_slots(slot_a: int, slot_b: int) -> bool:
	if slot_a < 0 or slot_a >= slot_count:
		return false

	if slot_b < 0 or slot_b >= slot_count:
		return false

	if slot_a == slot_b:
		return false

	var temp: Dictionary = slots[slot_a].duplicate(true)

	slots[slot_a] = slots[slot_b].duplicate(true)
	slots[slot_b] = temp

	print("Swapped slots: ", slot_a + 1, " <-> ", slot_b + 1)

	return true
```

### FILE: `res://inventory_data.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://cmqoqtaen8nba
```

### FILE: `res://inventory_manager.gd`

- Category: Scripts
- Size: 4.89 KB

```text

extends Node

const InventoryData = preload("res://inventory_data.gd")
const HotbarSystem = preload("res://hotbar_system.gd")
const ItemDatabase = preload("res://item_database.gd")

const INVENTORY_SIZE: int = 36
const HOTBAR_SIZE: int = 9

var inventory: RefCounted
var hotbar_container: RefCounted
var hotbar: RefCounted


func _ready() -> void:
	inventory = InventoryData.new(INVENTORY_SIZE)
	hotbar_container = InventoryData.new(HOTBAR_SIZE)

	hotbar = HotbarSystem.new(hotbar_container)

	print("================================")
	print("Inventory Manager initialized!")
	print("Inventory slots: ", inventory.slot_count)
	print("Hotbar slots: ", hotbar_container.slot_count)
	print("================================")

	# TEST DATA
	add_item("wood", 50)
	add_item("stone", 30)
	add_item("grass", 20)

	print("Test items added!")
	print("Wood: ", get_item_count("wood"))
	print("Stone: ", get_item_count("stone"))
	print("Grass: ", get_item_count("grass"))


# ==========================================
# INVENTORY
# ==========================================

func add_item(item_id: String, amount: int) -> int:
	if inventory == null:
		return amount

	return inventory.add_item(item_id, amount)


func remove_item(item_id: String, amount: int) -> bool:
	if inventory == null:
		return false

	return inventory.remove_item(item_id, amount)


func get_item_count(item_id: String) -> int:
	if inventory == null:
		return 0

	return inventory.get_item_count(item_id)


# ==========================================
# HOTBAR
# ==========================================

func get_selected_item() -> Dictionary:
	if hotbar == null:
		return {}

	return hotbar.get_selected_item()


func get_selected_hotbar_item() -> Dictionary:
	return get_selected_item()


func select_hotbar_slot(slot_index: int) -> bool:
	if hotbar == null:
		return false

	return hotbar.select_slot(slot_index)


func add_item_to_hotbar(item_id: String, amount: int) -> int:
	if hotbar_container == null:
		return amount

	return hotbar_container.add_item(item_id, amount)


func remove_item_from_hotbar(item_id: String, amount: int) -> bool:
	if hotbar_container == null:
		return false

	return hotbar_container.remove_item(item_id, amount)


func get_hotbar_item_count(item_id: String) -> int:
	if hotbar_container == null:
		return 0

	return hotbar_container.get_item_count(item_id)


# ==========================================
# MOVE / MERGE / SWAP SLOTS
# ==========================================

func move_or_merge_slots(
	container_a: RefCounted,
	index_a: int,
	container_b: RefCounted,
	index_b: int
) -> bool:

	if container_a == null or container_b == null:
		return false

	if index_a < 0 or index_a >= container_a.slot_count:
		return false

	if index_b < 0 or index_b >= container_b.slot_count:
		return false

	if container_a == container_b and index_a == index_b:
		return false

	var source: Dictionary = container_a.get_slot(index_a)
	var target: Dictionary = container_b.get_slot(index_b)

	# Không có vật phẩm ở ô nguồn
	if source.is_empty() or source["item_id"] == "":
		return false

	var source_id: String = source["item_id"]
	var source_amount: int = int(source["amount"])

	var target_id: String = target["item_id"]
	var target_amount: int = int(target["amount"])

	# --------------------------------------
	# TRƯỜNG HỢP 1: Ô ĐÍCH TRỐNG
	# --------------------------------------

	if target_id == "":
		container_b.slots[index_b] = source.duplicate(true)
		container_a.slots[index_a] = container_a.create_slot()

		print("Moved stack: ", source_id, " x", source_amount)
		return true

	# --------------------------------------
	# TRƯỜNG HỢP 2: CÙNG LOẠI VẬT PHẨM
	# --------------------------------------

	if source_id == target_id:
		var max_stack: int = ItemDatabase.get_max_stack(source_id)

		if target_amount >= max_stack:
			return false

		var available_space: int = max_stack - target_amount
		var transferred: int = mini(available_space, source_amount)

		if transferred <= 0:
			return false

		container_b.slots[index_b]["amount"] += transferred
		container_a.slots[index_a]["amount"] -= transferred

		if container_a.slots[index_a]["amount"] <= 0:
			container_a.slots[index_a] = container_a.create_slot()

		print(
			"Merged ", transferred, " ", source_id,
			" | Target: ", container_b.slots[index_b]["amount"]
		)

		return true

	# --------------------------------------
	# TRƯỜNG HỢP 3: KHÁC LOẠI - HOÁN ĐỔI
	# --------------------------------------

	container_a.slots[index_a] = target.duplicate(true)
	container_b.slots[index_b] = source.duplicate(true)

	print("Swapped different item stacks!")

	return true


# ==========================================
# LEGACY SWAP COMPATIBILITY
# ==========================================

func swap_between_containers(
	container_a: RefCounted,
	index_a: int,
	container_b: RefCounted,
	index_b: int
) -> bool:

	return move_or_merge_slots(
		container_a,
		index_a,
		container_b,
		index_b
	)
```

### FILE: `res://inventory_manager.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://0a0xgjtj8f44
```

### FILE: `res://inventory_ui.gd`

- Category: Scripts
- Size: 12.75 KB

```text

extends CanvasLayer

const INVENTORY_SIZE: int = 36
const COLUMNS: int = 9
const SLOT_SIZE: Vector2 = Vector2(64, 64)
const SLOT_GAP: int = 5

const ItemDatabase = preload("res://item_database.gd")

var screen: Control
var inventory_panel: PanelContainer
var inventory_grid: GridContainer

var slots: Array[PanelContainer] = []
var item_labels: Array[Label] = []
var amount_labels: Array[Label] = []

var is_open: bool = false

# Trang thai vat pham dang cam
var selected_container: RefCounted = null
var selected_slot_index: int = -1

# Giao dien vat pham di theo chuot
var cursor_panel: PanelContainer
var cursor_item_label: Label
var cursor_amount_label: Label


func _ready() -> void:
	layer = 20

	create_inventory_ui()
	create_cursor_ui()

	inventory_panel.visible = false
	screen.mouse_filter = Control.MOUSE_FILTER_IGNORE

	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	print("Inventory UI initialized!")


# ==========================================
# PROCESS
# ==========================================

func _process(_delta: float) -> void:
	if selected_container == null:
		return

	if cursor_panel == null:
		return

	var mouse_position: Vector2 = get_viewport().get_mouse_position()

	cursor_panel.position = mouse_position - cursor_panel.size / 2.0


# ==========================================
# INPUT
# ==========================================

func _input(event: InputEvent) -> void:

	# KEYBOARD
	if event is InputEventKey:
		if not event.pressed or event.echo:
			return

		if event.keycode == KEY_E:
			toggle_inventory()
			get_viewport().set_input_as_handled()

		elif event.keycode == KEY_ESCAPE:
			if selected_container != null:
				cancel_selection()
				get_viewport().set_input_as_handled()

			elif is_open:
				close_inventory()
				get_viewport().set_input_as_handled()

		return

	# MOUSE
	if not event is InputEventMouseButton:
		return

	if event.button_index != MOUSE_BUTTON_LEFT:
		return

	if not event.pressed:
		return

	if not is_open:
		return

	var mouse_position: Vector2 = get_viewport().get_mouse_position()

	handle_inventory_click(mouse_position)

	get_viewport().set_input_as_handled()


# ==========================================
# HANDLE CLICK
# ==========================================

func handle_inventory_click(mouse_position: Vector2) -> void:

	var target_container: RefCounted = null
	var target_index: int = -1

	# Tim o dich trong Inventory
	for i in range(slots.size()):
		if slots[i].get_global_rect().has_point(mouse_position):
			target_container = InventoryManager.inventory
			target_index = i
			break

	# Neu khong nam trong Inventory, kiem tra Hotbar
	if target_container == null:

		var hotbar_ui = get_tree().get_first_node_in_group("hotbar_ui")

		if hotbar_ui != null:
			for i in range(hotbar_ui.slots.size()):
				if hotbar_ui.slots[i].get_global_rect().has_point(mouse_position):
					target_container = InventoryManager.hotbar_container
					target_index = i
					break

	# Khong bam vao o vat pham nao
	if target_container == null:
		return

	# ======================================
	# LAN BAM DAU: PICK ITEM
	# ======================================

	if selected_container == null:
		pick_item(target_container, target_index)
		return

	# ======================================
	# BAM LAI CHINH O DANG CAM: HUY CHON
	# ======================================

	if selected_container == target_container:
		if selected_slot_index == target_index:
			cancel_selection()
			return

	# ======================================
	# LAN BAM THU HAI: MOVE / MERGE / SWAP
	# ======================================

	var success: bool = InventoryManager.move_or_merge_slots(
		selected_container,
		selected_slot_index,
		target_container,
		target_index
	)

	if success:
		print("Item placed successfully!")

		refresh_all_containers()

		clear_selection()


# ==========================================
# PICK ITEM
# ==========================================

func pick_item(
	target_container: RefCounted,
	target_index: int
) -> void:

	var slot_data: Dictionary = target_container.get_slot(target_index)

	if slot_data.is_empty():
		return

	if slot_data["item_id"] == "":
		return

	selected_container = target_container
	selected_slot_index = target_index

	update_cursor_display()

	cursor_panel.visible = true

	print(
		"Picked item: ",
		slot_data["item_id"],
		" x",
		slot_data["amount"]
	)


# ==========================================
# CANCEL SELECTION
# ==========================================

func cancel_selection() -> void:

	print("Selection cancelled!")

	clear_selection()


# ==========================================
# CLEAR SELECTION
# ==========================================

func clear_selection() -> void:

	selected_container = null
	selected_slot_index = -1

	cursor_panel.visible = false


# ==========================================
# UPDATE CURSOR DISPLAY
# ==========================================

func update_cursor_display() -> void:

	if selected_container == null:
		return

	var slot_data: Dictionary = selected_container.get_slot(
		selected_slot_index
	)

	if slot_data.is_empty():
		return

	var item_id: String = slot_data["item_id"]
	var amount: int = int(slot_data["amount"])

	var item_data: Dictionary = ItemDatabase.get_item(item_id)

	if item_data.is_empty():
		cursor_item_label.text = item_id
	else:
		cursor_item_label.text = item_data["name"]

	cursor_amount_label.text = str(amount)

	cursor_panel.reset_size()

	await get_tree().process_frame

	cursor_panel.reset_size()


# ==========================================
# CREATE CURSOR UI
# ==========================================

func create_cursor_ui() -> void:

	cursor_panel = PanelContainer.new()
	cursor_panel.name = "CursorItem"
	cursor_panel.visible = false
	cursor_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cursor_panel.z_index = 100

	cursor_panel.custom_minimum_size = Vector2(110, 55)

	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.12, 0.14, 0.17, 0.95)
	style.border_color = Color(1.0, 0.85, 0.35, 1.0)
	style.set_border_width_all(2)
	style.set_corner_radius_all(6)

	cursor_panel.add_theme_stylebox_override("panel", style)

	var content := VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE

	cursor_item_label = Label.new()
	cursor_item_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cursor_item_label.add_theme_font_size_override("font_size", 12)
	cursor_item_label.add_theme_color_override(
		"font_color",
		Color.WHITE
	)
	cursor_item_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	cursor_amount_label = Label.new()
	cursor_amount_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cursor_amount_label.add_theme_font_size_override("font_size", 12)
	cursor_amount_label.add_theme_color_override(
		"font_color",
		Color(1.0, 0.85, 0.35)
	)
	cursor_amount_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	content.add_child(cursor_item_label)
	content.add_child(cursor_amount_label)

	cursor_panel.add_child(content)

	screen.add_child(cursor_panel)


# ==========================================
# CREATE INVENTORY UI
# ==========================================

func create_inventory_ui() -> void:

	screen = Control.new()
	screen.name = "InventoryScreen"
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	screen.mouse_filter = Control.MOUSE_FILTER_IGNORE

	add_child(screen)

	var center := CenterContainer.new()
	center.name = "InventoryCenter"
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	screen.add_child(center)

	inventory_panel = PanelContainer.new()
	inventory_panel.name = "InventoryPanel"
	inventory_panel.custom_minimum_size = Vector2(680, 390)
	inventory_panel.size = Vector2(680, 390)

	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.055, 0.065, 0.075, 0.96)
	panel_style.border_color = Color(0.45, 0.48, 0.52, 1.0)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(10)

	inventory_panel.add_theme_stylebox_override("panel", panel_style)

	center.add_child(inventory_panel)

	var main_container := VBoxContainer.new()
	main_container.add_theme_constant_override("separation", 15)
	inventory_panel.add_child(main_container)

	# TITLE
	var title := Label.new()
	title.text = "INVENTORY"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 24)
	title.add_theme_color_override(
		"font_color",
		Color(1.0, 0.85, 0.35)
	)
	main_container.add_child(title)

	# DESCRIPTION
	var description := Label.new()
	description.text = "Your collected resources and items"
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.add_theme_font_size_override("font_size", 12)
	description.add_theme_color_override(
		"font_color",
		Color(0.7, 0.72, 0.75)
	)
	main_container.add_child(description)

	# INVENTORY GRID
	inventory_grid = GridContainer.new()
	inventory_grid.name = "InventoryGrid"
	inventory_grid.columns = COLUMNS

	inventory_grid.add_theme_constant_override("h_separation", SLOT_GAP)
	inventory_grid.add_theme_constant_override("v_separation", SLOT_GAP)

	main_container.add_child(inventory_grid)

	for i in range(INVENTORY_SIZE):
		create_slot(i)


# ==========================================
# CREATE SLOT
# ==========================================

func create_slot(index: int) -> void:

	var panel := PanelContainer.new()
	panel.name = "Slot_" + str(index + 1)
	panel.custom_minimum_size = SLOT_SIZE
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.10, 0.115, 0.13, 1.0)
	style.border_color = Color(0.30, 0.33, 0.37, 1.0)
	style.set_border_width_all(1)
	style.set_corner_radius_all(5)

	panel.add_theme_stylebox_override("panel", style)

	var content := VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 2)
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE

	# SLOT NUMBER
	var number_label := Label.new()
	number_label.text = str(index + 1)
	number_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	number_label.add_theme_font_size_override("font_size", 9)
	number_label.add_theme_color_override(
		"font_color",
		Color(0.55, 0.58, 0.62)
	)
	number_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	# ITEM NAME
	var item_label := Label.new()
	item_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item_label.add_theme_font_size_override("font_size", 11)
	item_label.add_theme_color_override(
		"font_color",
		Color.WHITE
	)
	item_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	# ITEM AMOUNT
	var amount_label := Label.new()
	amount_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	amount_label.add_theme_font_size_override("font_size", 11)
	amount_label.add_theme_color_override(
		"font_color",
		Color(1.0, 0.85, 0.35)
	)
	amount_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	content.add_child(number_label)
	content.add_child(item_label)
	content.add_child(amount_label)

	panel.add_child(content)
	inventory_grid.add_child(panel)

	slots.append(panel)
	item_labels.append(item_label)
	amount_labels.append(amount_label)


# ==========================================
# REFRESH INVENTORY
# ==========================================

func refresh_inventory() -> void:

	for i in range(INVENTORY_SIZE):

		var slot_data: Dictionary = InventoryManager.inventory.get_slot(i)

		var item_id: String = slot_data["item_id"]
		var amount: int = slot_data["amount"]

		if item_id == "" or amount <= 0:
			item_labels[i].text = ""
			amount_labels[i].text = ""
			continue

		var item_data: Dictionary = ItemDatabase.get_item(item_id)

		if item_data.is_empty():
			item_labels[i].text = item_id
		else:
			item_labels[i].text = item_data["name"]

		amount_labels[i].text = str(amount)


# ==========================================
# REFRESH ALL CONTAINERS
# ==========================================

func refresh_all_containers() -> void:

	refresh_inventory()

	var hotbar_ui = get_tree().get_first_node_in_group("hotbar_ui")

	if hotbar_ui != null:
		hotbar_ui.refresh_hotbar()


# ==========================================
# OPEN INVENTORY
# ==========================================

func open_inventory() -> void:

	is_open = true

	inventory_panel.visible = true
	screen.mouse_filter = Control.MOUSE_FILTER_STOP

	refresh_all_containers()

	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	print("Inventory opened!")


# ==========================================
# CLOSE INVENTORY
# ==========================================

func close_inventory() -> void:

	is_open = false

	clear_selection()

	inventory_panel.visible = false
	screen.mouse_filter = Control.MOUSE_FILTER_IGNORE

	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	print("Inventory closed!")


# ==========================================
# TOGGLE INVENTORY
# ==========================================

func toggle_inventory() -> void:

	if is_open:
		close_inventory()
	else:
		open_inventory()
```

### FILE: `res://inventory_ui.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://boes2po0og64q
```

### FILE: `res://item_database.gd`

- Category: Scripts
- Size: 1.12 KB

```text

extends RefCounted

const MAX_STACK_SIZE: int = 64

const ITEMS: Dictionary = {
	"wood": {
		"id": "wood",
		"name": "Wood",
		"description": "Basic wooden resource.",
		"category": "resource",
		"max_stack": MAX_STACK_SIZE
	},
	"stone": {
		"id": "stone",
		"name": "Stone",
		"description": "A basic stone resource.",
		"category": "resource",
		"max_stack": MAX_STACK_SIZE
	},
	"grass": {
		"id": "grass",
		"name": "Grass",
		"description": "A basic plant resource.",
		"category": "resource",
		"max_stack": MAX_STACK_SIZE
	},
	"wood_floor": {
		"id": "wood_floor",
		"name": "Wood Floor",
		"description": "A wooden floor building piece.",
		"category": "building",
		"max_stack": MAX_STACK_SIZE
	}
}


static func get_item(item_id: String) -> Dictionary:
	if not ITEMS.has(item_id):
		return {}

	return ITEMS[item_id].duplicate(true)


static func has_item(item_id: String) -> bool:
	return ITEMS.has(item_id)


static func get_all_item_ids() -> Array:
	return ITEMS.keys()


static func get_max_stack(item_id: String) -> int:
	var item: Dictionary = get_item(item_id)

	if item.is_empty():
		return 0

	return int(item["max_stack"])
```

### FILE: `res://item_database.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://dnqbgn8ieif4x
```

### FILE: `res://project.godot`

- Category: Data
- Size: 880 B

```text
; Engine configuration file.
; It's best edited using the editor UI and not directly,
; since the parameters that go here are not all obvious.
;
; Format:
;   [section] ; section goes between []
;   param=value ; assign values to parameters

config_version=5

[application]

config/name="ZombieGarden"
config/features=PackedStringArray("4.8", "Forward Plus")
config/icon="res://icon.svg"

[autoload]

InventoryManager="*uid://0a0xgjtj8f44"

[display]

window/stretch/mode="canvas_items"
window/stretch/aspect="expand"

[editor_plugins]

enabled=PackedStringArray("res://addons/zombiegarden_developer_tools/plugin.cfg")

[gui]

common/auto_focus_strategy=1

[input_devices]

joypads/ignore_joypad_on_unfocused_application=true

[physics]

3d/physics_engine="Jolt Physics"

[rendering]

rendering_device/driver.windows="d3d12"
lights_and_shadows/multi_bounce_occlusion/enabled=true
```

### FILE: `res://rock_generator.gd`

- Category: Scripts
- Size: 5.16 KB

```text

extends Node3D

var island_generator: Object
var biome_generator: Object
var obstacle_registry: Node

var world_seed: int = 12345
var map_size: float = 1024.0

var rng := RandomNumberGenerator.new()

@export var rock_attempts: int = 5000

var rock_mesh: SphereMesh
var rock_materials: Array[StandardMaterial3D] = []


# ==========================================
# KHOI TAO
# ==========================================

func setup(
	island: Object,
	biome: Object,
	seed_value: int,
	world_size: float
) -> void:

	island_generator = island
	biome_generator = biome

	world_seed = seed_value
	map_size = world_size

	rng.seed = world_seed + 7000

	# Ket noi Registry
	obstacle_registry = island_generator.obstacle_registry

	setup_materials()
	setup_rock_mesh()


# ==========================================
# VAT LIEU DA
# ==========================================

func setup_materials() -> void:

	rock_materials.clear()

	# Grassland
	rock_materials.append(
		create_material(Color(0.43, 0.43, 0.40))
	)

	# Forest
	rock_materials.append(
		create_material(Color(0.30, 0.32, 0.29))
	)

	# Mountain
	rock_materials.append(
		create_material(Color(0.48, 0.47, 0.44))
	)

	# Swamp
	rock_materials.append(
		create_material(Color(0.25, 0.29, 0.25))
	)


func create_material(color: Color) -> StandardMaterial3D:

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0

	return material


# ==========================================
# TAO MESH DA LOW POLY
# ==========================================

func setup_rock_mesh() -> void:

	rock_mesh = SphereMesh.new()

	rock_mesh.radius = 0.5
	rock_mesh.height = 0.8

	rock_mesh.radial_segments = 7
	rock_mesh.rings = 4


# ==========================================
# LAY DO CAO BE MAT
# ==========================================

func get_ground_height(x: float, z: float) -> float:

	return float(
		island_generator.call(
			"get_surface_height",
			x,
			z
		)
	)


# ==========================================
# SINH DA
# ==========================================

func generate() -> void:

	var instances_by_biome: Array[Array] = [
		[],
		[],
		[],
		[]
	]

	var spawn_radius: float = map_size * 0.40

	var total_registered: int = 0

	for i in range(rock_attempts):

		var angle: float = rng.randf_range(0.0, TAU)

		var distance: float = sqrt(
			rng.randf()
		) * spawn_radius

		var x: float = cos(angle) * distance
		var z: float = sin(angle) * distance

		# Lay do cao thuc te tren mesh
		var height: float = get_ground_height(x, z)

		# Khong sinh da duoi nuoc hoac tren bai cat
		if height < 8.0:
			continue

		# Kiem tra do doc tren be mat mesh
		var height_x: float = get_ground_height(
			x + 3.0,
			z
		)

		var height_z: float = get_ground_height(
			x,
			z + 3.0
		)

		if absf(height_x - height) > 8.0:
			continue

		if absf(height_z - height) > 8.0:
			continue

		# Xac dinh biome
		var biome_id: int = int(
			biome_generator.call(
				"get_biome",
				x,
				z,
				height
			)
		)

		if biome_id < 0 or biome_id > 3:
			continue

		if rng.randf() > get_rock_chance(biome_id):
			continue

		# Kich thuoc da ngau nhien
		var scale_x: float = rng.randf_range(0.8, 1.8)
		var scale_y: float = rng.randf_range(0.7, 1.5)
		var scale_z: float = rng.randf_range(0.8, 1.7)

		var rock_scale := Vector3(
			scale_x,
			scale_y,
			scale_z
		)

		var rotation_y: float = rng.randf_range(
			0.0,
			TAU
		)

		var basis := Basis(
			Vector3.UP,
			rotation_y
		).scaled(rock_scale)

		# Day da chim nhe vao mat dat
		var position := Vector3(
			x,
			height + scale_y * 0.36,
			z
		)

		var transform := Transform3D(
			basis,
			position
		)

		instances_by_biome[biome_id].append(transform)

		# Dang ky da vao Registry
		if obstacle_registry != null:

			var obstacle_radius: float = (
				maxf(scale_x, scale_z) * 0.5
			)

			obstacle_registry.register_obstacle(
				position,
				obstacle_radius,
				"rock"
			)

			total_registered += 1

	# Tao MultiMesh theo biome
	var total_rocks: int = 0

	for biome_id in range(4):

		var transforms: Array = instances_by_biome[biome_id]

		if transforms.is_empty():
			continue

		create_rock_batch(
			biome_id,
			transforms
		)

		total_rocks += transforms.size()

	print("Rocks created: ", total_rocks)
	print("Rocks registered: ", total_registered)


# ==========================================
# MAT DO DA THEO BIOME
# ==========================================

func get_rock_chance(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 0.12

		1: # FOREST
			return 0.18

		2: # MOUNTAIN
			return 0.65

		3: # SWAMP
			return 0.08

	return 0.0


# ==========================================
# TAO MULTIMESH
# ==========================================

func create_rock_batch(
	biome_id: int,
	transforms: Array
) -> void:

	var multimesh := MultiMesh.new()

	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = rock_mesh
	multimesh.instance_count = transforms.size()

	for i in range(transforms.size()):

		multimesh.set_instance_transform(
			i,
			transforms[i]
		)

	var instance := MultiMeshInstance3D.new()

	instance.name = "Rocks_Biome_" + str(biome_id)
	instance.multimesh = multimesh
	instance.material_override = rock_materials[biome_id]

	add_child(instance)
```

### FILE: `res://rock_generator.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://4iq6cwog4syc
```

### FILE: `res://scenes/building_system.gd`

- Category: Scripts
- Size: 6.21 KB

```text

extends Node3D

@export var player_body: CollisionObject3D
@export var rotation_speed: float = 90.0
@export var grid_size: float = 1.0

var camera: Camera3D
var obstacle_registry: Node

var build_mode_active: bool = false

var preview: MeshInstance3D
var preview_material: StandardMaterial3D

var preview_rotation: float = 0.0
var placement_valid: bool = false

var placement_check_radius: float = 0.7072

var placed_floor_count: int = 0


# ==========================================
# KHOI TAO
# ==========================================

func _ready() -> void:

	if player_body != null:
		camera = player_body.find_child(
			"Camera3D",
			true,
			false
		) as Camera3D

	if camera == null:
		push_error("Building System: Cannot find Camera3D inside Player!")
		return

	obstacle_registry = get_parent().get_node_or_null(
		"WorldObstacleRegistry"
	)

	if obstacle_registry == null:
		push_error("Building System: WorldObstacleRegistry not found!")
		return

	create_preview()

	print("Building System initialized!")
	print("Obstacle Registry connected!")


# ==========================================
# TAO VAT THE XEM TRUOC
# ==========================================

func create_preview() -> void:

	preview = MeshInstance3D.new()
	preview.name = "BuildPreview"

	var box := BoxMesh.new()
	box.size = Vector3(1.0, 0.2, 1.0)

	preview.mesh = box

	preview_material = StandardMaterial3D.new()

	preview_material.albedo_color = Color(
		0.2, 0.9, 0.3, 0.45
	)

	preview_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	preview_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	preview_material.cull_mode = BaseMaterial3D.CULL_DISABLED

	preview.material_override = preview_material
	preview.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	preview.visible = false

	add_child(preview)


# ==========================================
# NHAN INPUT
# ==========================================

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventKey:

		if event.pressed and not event.echo:

			if event.keycode == KEY_B:

				build_mode_active = not build_mode_active
				preview.visible = build_mode_active

				if build_mode_active:
					print("Build Mode: ON")
				else:
					print("Build Mode: OFF")

	# Dat san bang chuot trai
	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:

				if build_mode_active:
					if placement_valid and preview.visible:
						place_floor()


# ==========================================
# CAP NHAT BUILD PREVIEW
# ==========================================

func _process(delta: float) -> void:

	if not build_mode_active:
		return

	if Input.is_key_pressed(KEY_R):

		preview_rotation += deg_to_rad(
			rotation_speed
		) * delta

		if preview_rotation >= TAU:
			preview_rotation = fposmod(
				preview_rotation,
				TAU
			)

	update_preview()


# ==========================================
# GRID SNAP
# ==========================================

func snap_to_grid(value: float) -> float:

	return floorf(
		value / grid_size
	) * grid_size + grid_size * 0.5


# ==========================================
# KIEM TRA VI TRI XAY DUNG
# ==========================================

func validate_placement(position: Vector3) -> bool:

	if obstacle_registry == null:
		return false

	var blocked: bool = obstacle_registry.is_area_blocked(
		position,
		placement_check_radius
	)

	return not blocked


# ==========================================
# CAP NHAT MAU PREVIEW
# ==========================================

func update_preview_color() -> void:

	if placement_valid:

		preview_material.albedo_color = Color(
			0.2, 0.9, 0.3, 0.45
		)

	else:

		preview_material.albedo_color = Color(
			0.95, 0.12, 0.12, 0.55
		)


# ==========================================
# TIM VI TRI TREN MAT DAT
# ==========================================

func update_preview() -> void:

	if camera == null:
		preview.visible = false
		return

	var ray_origin: Vector3 = camera.global_position
	var ray_direction: Vector3 = -camera.global_basis.z

	var ray_end: Vector3 = ray_origin + ray_direction * 2000.0

	var query := PhysicsRayQueryParameters3D.create(
		ray_origin,
		ray_end
	)

	query.collision_mask = 1

	if player_body != null:
		query.exclude = [player_body.get_rid()]

	var space_state := get_world_3d().direct_space_state
	var result := space_state.intersect_ray(query)

	if result.is_empty():

		preview.visible = false
		placement_valid = false
		return

	var hit_position: Vector3 = result["position"]

	var snapped_x: float = snap_to_grid(
		hit_position.x
	)

	var snapped_z: float = snap_to_grid(
		hit_position.z
	)

	var snapped_position := Vector3(
		snapped_x,
		hit_position.y + 0.1,
		snapped_z
	)

	preview.global_position = snapped_position

	preview.global_rotation = Vector3(
		0.0,
		preview_rotation,
		0.0
	)

	placement_valid = validate_placement(
		snapped_position
	)

	update_preview_color()

	preview.visible = true


# ==========================================
# DAT SAN GO THAT
# ==========================================

func place_floor() -> void:

	if not placement_valid:
		return

	# Tao StaticBody3D
	var floor_body := StaticBody3D.new()

	floor_body.name = "WoodFloor"

	# Tao mesh
	var floor_mesh := BoxMesh.new()

	floor_mesh.size = Vector3(
		1.0,
		0.2,
		1.0
	)

	var mesh_instance := MeshInstance3D.new()

	mesh_instance.name = "Mesh"
	mesh_instance.mesh = floor_mesh

	# Vat lieu go
	var wood_material := StandardMaterial3D.new()

	wood_material.albedo_color = Color(
		0.48,
		0.27,
		0.12
	)

	wood_material.roughness = 1.0

	mesh_instance.material_override = wood_material

	floor_body.add_child(mesh_instance)

	# Tao va cham vat ly
	var collision := CollisionShape3D.new()

	var box_shape := BoxShape3D.new()

	box_shape.size = Vector3(
		1.0,
		0.2,
		1.0
	)

	collision.shape = box_shape

	floor_body.add_child(collision)

	# Them vao World
	get_tree().current_scene.add_child(
		floor_body
	)

	# Dat vi tri va goc xoay
	floor_body.global_position = preview.global_position
	floor_body.global_rotation = preview.global_rotation

	# Dang ky san vao Registry
	obstacle_registry.register_obstacle(
		floor_body.global_position,
		placement_check_radius,
		"floor"
	)

	placed_floor_count += 1

	print(
		"Wood floor placed! Total: ",
		placed_floor_count
	)
```

### FILE: `res://scenes/building_system.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://6ivclyqpxrs2
```

### FILE: `res://scenes/hotbar_ui.gd`

- Category: Scripts
- Size: 5.56 KB

```text

extends CanvasLayer

const HOTBAR_SIZE: int = 9
const SLOT_SIZE: Vector2 = Vector2(64, 64)
const SLOT_GAP: float = 5.0

const ItemDatabase = preload("res://item_database.gd")

var slots: Array[PanelContainer] = []
var item_labels: Array[Label] = []
var amount_labels: Array[Label] = []

var selected_slot: int = 0
var container: HBoxContainer


func _ready() -> void:
	layer = 10

	add_to_group("hotbar_ui")

	create_hotbar()
	update_selection()
	refresh_hotbar()

	InventoryManager.select_hotbar_slot(selected_slot)

	print("Hotbar UI initialized!")


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if not event.pressed:
			return

		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			select_previous_slot()
			get_viewport().set_input_as_handled()

		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			select_next_slot()
			get_viewport().set_input_as_handled()


# ==========================================
# CREATE HOTBAR
# ==========================================

func create_hotbar() -> void:
	container = HBoxContainer.new()
	container.name = "HotbarContainer"

	container.add_theme_constant_override("separation", int(SLOT_GAP))
	container.alignment = BoxContainer.ALIGNMENT_CENTER

	add_child(container)

	var viewport_size: Vector2 = get_viewport().get_visible_rect().size

	var total_width: float = (
		HOTBAR_SIZE * SLOT_SIZE.x
		+ (HOTBAR_SIZE - 1) * SLOT_GAP
	)

	container.set_anchors_preset(Control.PRESET_TOP_LEFT)
	container.custom_minimum_size = Vector2(total_width, SLOT_SIZE.y)
	container.size = Vector2(total_width, SLOT_SIZE.y)

	container.position = Vector2(
		(viewport_size.x - total_width) / 2.0,
		viewport_size.y - 85.0
	)

	for i in range(HOTBAR_SIZE):
		create_slot(i)


# ==========================================
# CREATE SLOT
# ==========================================

func create_slot(index: int) -> void:
	var panel := PanelContainer.new()

	panel.name = "Slot_" + str(index + 1)
	panel.custom_minimum_size = SLOT_SIZE
	panel.mouse_filter = Control.MOUSE_FILTER_STOP

	var style := StyleBoxFlat.new()

	style.bg_color = Color(0.055, 0.065, 0.075, 0.92)
	style.border_color = Color(0.35, 0.38, 0.42, 0.9)

	style.set_border_width_all(2)
	style.set_corner_radius_all(7)

	panel.add_theme_stylebox_override("panel", style)

	var content := VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 2)
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var number_label := Label.new()

	number_label.text = str(index + 1)
	number_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	number_label.add_theme_font_size_override("font_size", 10)
	number_label.add_theme_color_override(
		"font_color",
		Color(0.8, 0.82, 0.85)
	)
	number_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var item_label := Label.new()

	item_label.text = ""
	item_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item_label.add_theme_font_size_override("font_size", 12)
	item_label.add_theme_color_override(
		"font_color",
		Color.WHITE
	)
	item_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var amount_label := Label.new()

	amount_label.text = ""
	amount_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	amount_label.add_theme_font_size_override("font_size", 11)
	amount_label.add_theme_color_override(
		"font_color",
		Color(1.0, 0.85, 0.35)
	)
	amount_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	content.add_child(number_label)
	content.add_child(item_label)
	content.add_child(amount_label)

	panel.add_child(content)
	container.add_child(panel)

	slots.append(panel)
	item_labels.append(item_label)
	amount_labels.append(amount_label)


# ==========================================
# REFRESH HOTBAR
# ==========================================

func refresh_hotbar() -> void:
	for i in range(HOTBAR_SIZE):
		var slot_data: Dictionary = InventoryManager.hotbar_container.get_slot(i)

		if slot_data.is_empty():
			item_labels[i].text = ""
			amount_labels[i].text = ""
			continue

		var item_id: String = slot_data["item_id"]
		var amount: int = slot_data["amount"]

		if item_id == "" or amount <= 0:
			item_labels[i].text = ""
			amount_labels[i].text = ""
			continue

		var item_data: Dictionary = ItemDatabase.get_item(item_id)

		if item_data.is_empty():
			item_labels[i].text = item_id
		else:
			item_labels[i].text = item_data["name"]

		amount_labels[i].text = str(amount)


# ==========================================
# UPDATE SELECTION
# ==========================================

func update_selection() -> void:
	for i in range(slots.size()):
		var style := StyleBoxFlat.new()

		style.set_border_width_all(2)
		style.set_corner_radius_all(7)

		if i == selected_slot:
			style.bg_color = Color(0.13, 0.15, 0.18, 0.96)
			style.border_color = Color(1.0, 0.85, 0.35, 1.0)
		else:
			style.bg_color = Color(0.055, 0.065, 0.075, 0.92)
			style.border_color = Color(0.35, 0.38, 0.42, 0.9)

		slots[i].add_theme_stylebox_override("panel", style)


# ==========================================
# SELECT SLOT
# ==========================================

func select_slot(index: int) -> void:
	if index < 0 or index >= HOTBAR_SIZE:
		return

	selected_slot = index

	InventoryManager.select_hotbar_slot(selected_slot)

	update_selection()


func select_previous_slot() -> void:
	selected_slot -= 1

	if selected_slot < 0:
		selected_slot = HOTBAR_SIZE - 1

	InventoryManager.select_hotbar_slot(selected_slot)

	update_selection()


func select_next_slot() -> void:
	selected_slot += 1

	if selected_slot >= HOTBAR_SIZE:
		selected_slot = 0

	InventoryManager.select_hotbar_slot(selected_slot)

	update_selection()
```

### FILE: `res://scenes/hotbar_ui.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://gel3t60tllci
```

### FILE: `res://scenes/hotbar_ui.tscn`

- Category: Scenes
- Size: 242 B

```text
[gd_scene format=3 uid="uid://b02fe34rn77gb"]

[ext_resource type="Script" uid="uid://gel3t60tllci" path="res://scenes/hotbar_ui.gd" id="1_l8020"]

[node name="HotbarUI" type="CanvasLayer" unique_id=774887553]
script = ExtResource("1_l8020")
```

### FILE: `res://scenes/inventory_slot.gd`

- Category: Scripts
- Size: 2.32 KB

```text
extends PanelContainer

const ItemDatabase = preload("res://item_database.gd")

@onready var item_icon: TextureRect = %ItemIcon
@onready var amount_label: Label = %AmountLabel
@onready var slot_number: Label = %SlotNumber
@onready var highlight: ColorRect = %Highlight

var slot_index: int = -1
var slot_data: Dictionary = {}

var show_slot_number: bool = true
var show_item_name: bool = false


func _ready() -> void:
	highlight.visible = false

	item_icon.texture = null
	amount_label.text = ""
	slot_number.text = ""


# ==========================================
# SLOT NUMBER
# ==========================================

func set_slot_number(index: int) -> void:
	slot_index = index

	if show_slot_number:
		slot_number.text = str(index + 1)
	else:
		slot_number.text = ""


func get_slot_number() -> int:
	return slot_index


func set_show_slot_number(enable: bool) -> void:
	show_slot_number = enable

	if show_slot_number:
		slot_number.text = str(slot_index + 1)
	else:
		slot_number.text = ""


func set_show_item_name(enable: bool) -> void:
	show_item_name = enable


# ==========================================
# DATA
# ==========================================

func set_data(data: Dictionary) -> void:
	slot_data = data.duplicate(true)

	if slot_data.is_empty():
		clear()
		return

	var item_id: String = slot_data.get("item_id", "")
	var amount: int = slot_data.get("amount", 0)

	if item_id.is_empty() or amount <= 0:
		clear()
		return

	var item_data: Dictionary = ItemDatabase.get_item(item_id)

	if item_data.has("icon"):
		item_icon.texture = item_data["icon"]
	else:
		item_icon.texture = null

	if show_item_name:
		if item_data.has("name"):
			amount_label.text = item_data["name"]
		else:
			amount_label.text = item_id
	else:
		if amount > 1:
			amount_label.text = str(amount)
		else:
			amount_label.text = ""


func get_data() -> Dictionary:
	return slot_data.duplicate(true)


# ==========================================
# CLEAR
# ==========================================

func clear() -> void:
	slot_data.clear()

	item_icon.texture = null
	amount_label.text = ""


# ==========================================
# VISUAL
# ==========================================

func set_selected(enable: bool) -> void:
	highlight.visible = enable


func set_hover(enable: bool) -> void:
	modulate = Color(1.1, 1.1, 1.1) if enable else Color.WHITE
```

### FILE: `res://scenes/inventory_slot.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://baxh7odehu0u2
```

### FILE: `res://scenes/inventory_slot.tscn`

- Category: Scenes
- Size: 1.51 KB

```text
[gd_scene format=3 uid="uid://bb70v56xc2scn"]

[ext_resource type="Script" uid="uid://baxh7odehu0u2" path="res://scenes/inventory_slot.gd" id="1_dxvxp"]

[sub_resource type="StyleBoxFlat" id="StyleBoxFlat_dxvxp"]

[node name="InventorySlot" type="PanelContainer" unique_id=1829295555]
custom_minimum_size = Vector2(64, 64)
offset_right = 40.0
offset_bottom = 40.0
theme_override_styles/panel = SubResource("StyleBoxFlat_dxvxp")
script = ExtResource("1_dxvxp")

[node name="MarginContainer" type="MarginContainer" parent="." unique_id=2058908222]
layout_mode = 2
theme_override_constants/margin_left = 4
theme_override_constants/margin_top = 4
theme_override_constants/margin_right = 4
theme_override_constants/margin_bottom = 4

[node name="Root" type="Control" parent="MarginContainer" unique_id=1887654795]
layout_mode = 2
mouse_filter = 2

[node name="ItemIcon" type="TextureRect" parent="MarginContainer/Root" unique_id=953012325]
unique_name_in_owner = true
layout_mode = 0
offset_right = 40.0
offset_bottom = 40.0

[node name="AmountLabel" type="Label" parent="MarginContainer/Root" unique_id=373146684]
unique_name_in_owner = true
layout_mode = 0
offset_right = 40.0
offset_bottom = 23.0

[node name="SlotNumber" type="Label" parent="MarginContainer/Root" unique_id=1003636738]
unique_name_in_owner = true
layout_mode = 0
offset_right = 40.0
offset_bottom = 23.0

[node name="Highlight" type="ColorRect" parent="MarginContainer/Root" unique_id=300913873]
unique_name_in_owner = true
layout_mode = 0
offset_right = 40.0
offset_bottom = 40.0
```

### FILE: `res://scenes/inventory_ui.tscn`

- Category: Scenes
- Size: 241 B

```text
[gd_scene format=3 uid="uid://gygr77vdoe2n"]

[ext_resource type="Script" uid="uid://boes2po0og64q" path="res://inventory_ui.gd" id="1_tahbm"]

[node name="InventoryUI" type="CanvasLayer" unique_id=404715984]
script = ExtResource("1_tahbm")
```

### FILE: `res://scenes/island_generator.gd`

- Category: Scripts
- Size: 8.22 KB

```text

extends Node3D

@export var world_seed: int = 12345
@export var map_size: float = 1024.0
@export var resolution: int = 129

var edge_noise := FastNoiseLite.new()
var detail_noise := FastNoiseLite.new()
var mountain_noise := FastNoiseLite.new()

# WORLD OBSTACLE REGISTRY
var obstacle_registry: Node

# BIOME GENERATOR
var biome_generator = preload(
	"res://biome_generator.gd"
).new()

# VEGETATION GENERATOR
var vegetation_script = preload(
	"res://vegetation_generator.gd"
)

# GRASS GENERATOR
var grass_script = preload(
	"res://grass_generator.gd"
)

# ROCK GENERATOR
var rock_script = preload(
	"res://rock_generator.gd"
)


# ==========================================
# KHOI TAO THE GIOI
# ==========================================

func _ready() -> void:

	# Tim WorldObstacleRegistry trong World
	obstacle_registry = get_parent().get_node_or_null(
		"WorldObstacleRegistry"
	)

	if obstacle_registry == null:
		push_error("IslandGenerator: WorldObstacleRegistry not found!")
		return

	print("World Obstacle Registry connected!")

	setup_noise()

	# Khoi tao biome
	biome_generator.setup(world_seed)

	# Tao dia hinh va dai duong
	generate_island()
	create_ocean()

	# Tao cay
	var vegetation = vegetation_script.new()
	vegetation.name = "VegetationGenerator"
	add_child(vegetation)

	vegetation.setup(
		self,
		biome_generator,
		world_seed,
		map_size
	)

	vegetation.generate()

	# Tao co
	var grass = grass_script.new()
	grass.name = "GrassGenerator"
	add_child(grass)

	grass.setup(
		self,
		biome_generator,
		world_seed,
		map_size
	)

	grass.generate()

	# Tao da
	var rocks = rock_script.new()
	rocks.name = "RockGenerator"
	add_child(rocks)

	rocks.setup(
		self,
		biome_generator,
		world_seed,
		map_size
	)

	rocks.generate()


# ==========================================
# KHOI TAO NOISE
# ==========================================

func setup_noise() -> void:

	edge_noise.seed = world_seed
	edge_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	edge_noise.frequency = 1.0

	detail_noise.seed = world_seed + 1000
	detail_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	detail_noise.frequency = 1.0

	mountain_noise.seed = world_seed + 2000
	mountain_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	mountain_noise.frequency = 1.0


# ==========================================
# TAO DIA HINH DAO
# ==========================================

func generate_island() -> void:

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	var step: float = map_size / float(resolution - 1)
	var half_size: float = map_size / 2.0

	for z in range(resolution - 1):

		for x in range(resolution - 1):

			var x0: float = x * step - half_size
			var z0: float = z * step - half_size

			var x1: float = x0 + step
			var z1: float = z0 + step

			var a := Vector3(
				x0,
				get_height(x0, z0),
				z0
			)

			var b := Vector3(
				x1,
				get_height(x1, z0),
				z0
			)

			var c := Vector3(
				x0,
				get_height(x0, z1),
				z1
			)

			var d := Vector3(
				x1,
				get_height(x1, z1),
				z1
			)

			# Tam giac thu nhat
			add_terrain_vertex(surface, a)
			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, c)

			# Tam giac thu hai
			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, d)
			add_terrain_vertex(surface, c)

	# Tao normals
	surface.generate_normals()

	var island_mesh := surface.commit()

	# Hien thi dia hinh
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = "IslandMesh"
	mesh_instance.mesh = island_mesh

	var terrain_material := StandardMaterial3D.new()
	terrain_material.vertex_color_use_as_albedo = true
	terrain_material.roughness = 1.0

	mesh_instance.material_override = terrain_material

	add_child(mesh_instance)

	# Tao va cham
	var body := StaticBody3D.new()
	body.name = "IslandCollision"

	var collision := CollisionShape3D.new()
	collision.shape = island_mesh.create_trimesh_shape()

	body.add_child(collision)
	add_child(body)

	print(
		"Island collision created: ",
		collision.shape != null
	)


# ==========================================
# TINH DO CAO DIA HINH GOC
# ==========================================

func get_height(x: float, z: float) -> float:

	var distance: float = Vector2(x, z).length()

	# Hinh dang bo bien
	var edge_value: float = edge_noise.get_noise_2d(
		x * 0.003,
		z * 0.003
	)

	var island_radius: float = map_size * 0.42 * (
		1.0 + edge_value * 0.12
	)

	var normalized_distance: float = distance / island_radius

	# Do cao co ban
	var base_height: float = (
		1.0 - normalized_distance
	) * 38.0

	# Doi va dia hinh nho
	var hills: float = detail_noise.get_noise_2d(
		x * 0.006,
		z * 0.006
	) * 9.0

	# Tao nui
	var mountain_value: float = mountain_noise.get_noise_2d(
		x * 0.002,
		z * 0.002
	)

	var mountain_signal: float = maxf(
		0.0,
		mountain_value - 0.05
	)

	var mountain_height: float = pow(
		mountain_signal,
		1.5
	) * 95.0

	# Han che nui gan bo bien
	var mountain_factor: float = smooth_range(
		normalized_distance,
		0.22,
		0.48
	)

	mountain_factor *= 1.0 - smooth_range(
		normalized_distance,
		0.82,
		1.0
	)

	# Tong hop dia hinh
	var terrain_height: float = (
		base_height
		+ hills
		+ mountain_height * mountain_factor
	)

	return terrain_height


# ==========================================
# LAY DO CAO THUC TE TREN MESH
# ==========================================

func get_surface_height(x: float, z: float) -> float:

	var step: float = map_size / float(resolution - 1)
	var half_size: float = map_size / 2.0

	# Chuyen toa do thanh toa do luoi
	var grid_x: float = (x + half_size) / step
	var grid_z: float = (z + half_size) / step

	# Gioi han pham vi luoi
	grid_x = clampf(
		grid_x,
		0.0,
		float(resolution - 1)
	)

	grid_z = clampf(
		grid_z,
		0.0,
		float(resolution - 1)
	)

	var cell_x: int = mini(
		int(floor(grid_x)),
		resolution - 2
	)

	var cell_z: int = mini(
		int(floor(grid_z)),
		resolution - 2
	)

	var u: float = grid_x - float(cell_x)
	var v: float = grid_z - float(cell_z)

	var x0: float = float(cell_x) * step - half_size
	var z0: float = float(cell_z) * step - half_size

	var x1: float = x0 + step
	var z1: float = z0 + step

	# Bon dinh cua o luoi
	var a := Vector3(
		x0,
		get_height(x0, z0),
		z0
	)

	var b := Vector3(
		x1,
		get_height(x1, z0),
		z0
	)

	var c := Vector3(
		x0,
		get_height(x0, z1),
		z1
	)

	var d := Vector3(
		x1,
		get_height(x1, z1),
		z1
	)

	# Tam giac A-B-C
	if u + v <= 1.0:

		return (
			a.y * (1.0 - u - v)
			+ b.y * u
			+ c.y * v
		)

	# Tam giac B-D-C
	return (
		b.y * (1.0 - v)
		+ d.y * (u + v - 1.0)
		+ c.y * (1.0 - u)
	)


# ==========================================
# HAM NOI SUY MEM
# ==========================================

func smooth_range(
	value: float,
	edge0: float,
	edge1: float
) -> float:

	var t: float = clampf(
		(value - edge0) / (edge1 - edge0),
		0.0,
		1.0
	)

	return t * t * (3.0 - 2.0 * t)


# ==========================================
# MAU SAC DIA HINH
# ==========================================

func add_terrain_vertex(
	surface: SurfaceTool,
	vertex: Vector3
) -> void:

	var terrain_color: Color = get_terrain_color(
		vertex.x,
		vertex.z,
		vertex.y
	)

	surface.set_color(terrain_color)
	surface.add_vertex(vertex)


func get_terrain_color(
	x: float,
	z: float,
	height: float
) -> Color:

	var sand_color := Color(0.82, 0.72, 0.48)
	var rock_color := Color(0.38, 0.39, 0.37)

	var biome_color: Color = biome_generator.get_biome_color(
		x,
		z,
		height
	)

	# Chuyen tiep cat sang biome
	if height < 8.0:

		var sand_blend: float = clampf(
			(height - 1.0) / 7.0,
			0.0,
			1.0
		)

		return sand_color.lerp(
			biome_color,
			sand_blend
		)

	# Chuyen tiep biome sang da
	var rock_blend: float = smooth_range(
		height,
		48.0,
		75.0
	)

	return biome_color.lerp(
		rock_color,
		rock_blend
	)


# ==========================================
# TAO DAI DUONG
# ==========================================

func create_ocean() -> void:

	var ocean := MeshInstance3D.new()
	ocean.name = "Ocean"

	var ocean_mesh := PlaneMesh.new()
	ocean_mesh.size = Vector2(3000, 3000)

	ocean.mesh = ocean_mesh
	ocean.position.y = 0.0

	var water_material := StandardMaterial3D.new()

	water_material.albedo_color = Color(
		0.025,
		0.20,
		0.36
	)

	water_material.roughness = 0.18
	water_material.metallic = 0.0

	ocean.material_override = water_material

	add_child(ocean)

	print("Ocean created successfully!")
```

### FILE: `res://scenes/island_generator.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://bykuv00glkat0
```

### FILE: `res://scenes/island_generator_backup.gd`

- Category: Scripts
- Size: 3.54 KB

```text

extends Node3D

@export var world_seed: int = 12345
@export var map_size: float = 1024.0
@export var resolution: int = 129

var noise := FastNoiseLite.new()


func _ready() -> void:
	generate_island()
	create_ocean()


# ==========================================
# TAO DIA HINH DAO
# ==========================================

func generate_island() -> void:
	noise.seed = world_seed
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	noise.frequency = 1.0

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	var step := map_size / float(resolution - 1)
	var half_size := map_size / 2.0

	for z in range(resolution - 1):
		for x in range(resolution - 1):
			var x0 := x * step - half_size
			var z0 := z * step - half_size
			var x1 := x0 + step
			var z1 := z0 + step

			var a := Vector3(x0, get_height(x0, z0), z0)
			var b := Vector3(x1, get_height(x1, z0), z0)
			var c := Vector3(x0, get_height(x0, z1), z1)
			var d := Vector3(x1, get_height(x1, z1), z1)

			# Giu nguyen thu tu dinh tam giac da sua
			add_terrain_vertex(surface, a)
			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, c)

			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, d)
			add_terrain_vertex(surface, c)

	# Tao normals va mesh
	surface.generate_normals()
	var island_mesh := surface.commit()

	# Hien thi dia hinh
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = "IslandMesh"
	mesh_instance.mesh = island_mesh

	var terrain_material := StandardMaterial3D.new()
	terrain_material.vertex_color_use_as_albedo = true
	terrain_material.roughness = 1.0

	mesh_instance.material_override = terrain_material
	add_child(mesh_instance)

	# Tao va cham
	var body := StaticBody3D.new()
	body.name = "IslandCollision"

	var collision := CollisionShape3D.new()
	collision.shape = island_mesh.create_trimesh_shape()

	body.add_child(collision)
	add_child(body)

	print("Island collision created: ", collision.shape != null)


# ==========================================
# THEM DINH VA MAU SAC DIA HINH
# ==========================================

func add_terrain_vertex(surface: SurfaceTool, vertex: Vector3) -> void:
	surface.set_color(get_terrain_color(vertex.y))
	surface.add_vertex(vertex)


func get_terrain_color(height: float) -> Color:
	var sand_color: Color = Color(0.82, 0.72, 0.48)
	var grass_color: Color = Color(0.25, 0.55, 0.22)

	var blend: float = clampf(height / 6.0, 0.0, 1.0)

	return sand_color.lerp(grass_color, blend)


# ==========================================
# TINH DO CAO DIA HINH
# ==========================================

func get_height(x: float, z: float) -> float:
	var distance := Vector2(x, z).length()

	var edge_noise := noise.get_noise_2d(
		x * 0.003,
		z * 0.003
	)

	var island_radius := map_size * 0.42 * (1.0 + edge_noise * 0.12)
	var normalized_distance := distance / island_radius

	var base_height := (1.0 - normalized_distance) * 38.0

	var terrain_noise := noise.get_noise_2d(
		x * 0.012,
		z * 0.012
	) * 4.0

	return base_height + terrain_noise


# ==========================================
# TAO DAI DUONG
# ==========================================

func create_ocean() -> void:
	var ocean := MeshInstance3D.new()
	ocean.name = "Ocean"

	var ocean_mesh := PlaneMesh.new()
	ocean_mesh.size = Vector2(3000, 3000)

	ocean.mesh = ocean_mesh
	ocean.position.y = 0.0

	var water_material := StandardMaterial3D.new()
	water_material.albedo_color = Color(0.025, 0.20, 0.36)
	water_material.roughness = 0.18
	water_material.metallic = 0.0

	ocean.material_override = water_material

	add_child(ocean)

	print("Ocean created successfully!")
```

### FILE: `res://scenes/island_generator_backup.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://damrnlks5vgc
```

### FILE: `res://scenes/player.gd`

- Category: Scripts
- Size: 5.17 KB

```text

extends CharacterBody3D

@export var walk_speed: float = 5.0
@export var run_speed: float = 9.0
@export var jump_velocity: float = 4.5
@export var mouse_sensitivity: float = 0.003
@export var rotation_speed: float = 10.0

# Developer Mode
@export var fly_speed: float = 18.0
@export var fly_boost_speed: float = 45.0

var gravity: float = 9.8
var developer_mode: bool = false

# Luu collision ban dau
var original_collision_layer: int
var original_collision_mask: int

@onready var camera_pivot: Node3D = $CameraPivot
@onready var spring_arm: SpringArm3D = $CameraPivot/SpringArm3D
@onready var visual_root: Node3D = $VisualRoot


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	original_collision_layer = collision_layer
	original_collision_mask = collision_mask


# ==========================================
# INPUT
# ==========================================

func _unhandled_input(event: InputEvent) -> void:

	# Bat / tat Developer Mode bang F3
	if event is InputEventKey:
		if event.pressed and not event.echo:
			if event.keycode == KEY_F3:
				toggle_developer_mode()

	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			camera_pivot.rotation.y -= (
				event.relative.x * mouse_sensitivity
			)

			spring_arm.rotation.x -= (
				event.relative.y * mouse_sensitivity
			)

			spring_arm.rotation.x = clampf(
				spring_arm.rotation.x,
				deg_to_rad(-60),
				deg_to_rad(60)
			)

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


# ==========================================
# BAT / TAT DEVELOPER MODE
# ==========================================

func toggle_developer_mode() -> void:

	developer_mode = not developer_mode

	velocity = Vector3.ZERO

	if developer_mode:
		# Tat va cham de bay xuyen dia hinh
		collision_layer = 0
		collision_mask = 0

		print("DEVELOPER MODE: ON")
		print("Fly mode enabled!")

	else:
		# Khoi phuc va cham ban dau
		collision_layer = original_collision_layer
		collision_mask = original_collision_mask

		print("DEVELOPER MODE: OFF")
		print("Survival mode enabled!")


# ==========================================
# PHYSICS
# ==========================================

func _physics_process(delta: float) -> void:

	# Neu dang Developer Mode
	if developer_mode:
		process_flight(delta)
		return

	# Neu khong thi chay Survival Mode
	process_survival(delta)


# ==========================================
# SURVIVAL MOVEMENT
# ==========================================

func process_survival(delta: float) -> void:

	# Trong luc
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Nhay
	if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = jump_velocity

	# Nhan WASD
	var input_dir := Vector2.ZERO

	if Input.is_key_pressed(KEY_A):
		input_dir.x -= 1

	if Input.is_key_pressed(KEY_D):
		input_dir.x += 1

	if Input.is_key_pressed(KEY_W):
		input_dir.y -= 1

	if Input.is_key_pressed(KEY_S):
		input_dir.y += 1

	input_dir = input_dir.normalized()

	# Lay huong camera
	var yaw := camera_pivot.rotation.y

	var forward := Vector3(-sin(yaw), 0, -cos(yaw))
	var right := Vector3(cos(yaw), 0, -sin(yaw))

	# Di chuyen theo camera
	var direction := right * input_dir.x + forward * -input_dir.y
	direction = direction.normalized()

	# Toc do
	var current_speed := walk_speed

	if Input.is_key_pressed(KEY_CTRL):
		current_speed = run_speed

	velocity.x = direction.x * current_speed
	velocity.z = direction.z * current_speed

	# Xoay hinh anh nhan vat
	rotate_visual(direction, delta)

	move_and_slide()


# ==========================================
# DEVELOPER FLIGHT
# ==========================================


func process_flight(delta: float) -> void:

	# Nhan WASD
	var input_dir := Vector2.ZERO

	if Input.is_key_pressed(KEY_A):
		input_dir.x -= 1

	if Input.is_key_pressed(KEY_D):
		input_dir.x += 1

	if Input.is_key_pressed(KEY_W):
		input_dir.y -= 1

	if Input.is_key_pressed(KEY_S):
		input_dir.y += 1

	input_dir = input_dir.normalized()

	# Lay huong camera
	var yaw := camera_pivot.rotation.y

	var forward := Vector3(-sin(yaw), 0, -cos(yaw))
	var right := Vector3(cos(yaw), 0, -sin(yaw))

	var direction := right * input_dir.x + forward * -input_dir.y

	# Bay len va xuong
	if Input.is_key_pressed(KEY_SPACE):
		direction.y += 1.0

	if Input.is_key_pressed(KEY_SHIFT):
		direction.y -= 1.0

	if direction.length() > 0.0:
		direction = direction.normalized()

	# Ctrl de tang toc bay
	var current_speed := fly_speed

	if Input.is_key_pressed(KEY_CTRL):
		current_speed = fly_boost_speed

	velocity = direction * current_speed

	# Xoay nhan vat theo huong bay ngang
	var horizontal_direction := Vector3(
		direction.x,
		0.0,
		direction.z
	)

	rotate_visual(horizontal_direction, delta)

	move_and_slide()



# ==========================================
# XOAY NHAN VAT
# ==========================================

func rotate_visual(direction: Vector3, delta: float) -> void:

	if direction.length() > 0.1:
		var target_rotation := atan2(
			-direction.x,
			-direction.z
		)

		visual_root.rotation.y = lerp_angle(
			visual_root.rotation.y,
			target_rotation,
			minf(rotation_speed * delta, 1.0)
		)
```

### FILE: `res://scenes/player.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://cmfa17hfeb4d4
```

### FILE: `res://scenes/player.tscn`

- Category: Scenes
- Size: 1.03 KB

```text
[gd_scene format=3 uid="uid://4uvs3coswuum"]

[ext_resource type="Script" uid="uid://cmfa17hfeb4d4" path="res://scenes/player.gd" id="1_3vyb7"]

[sub_resource type="CapsuleShape3D" id="CapsuleShape3D_u8vuu"]

[sub_resource type="CapsuleMesh" id="CapsuleMesh_3vyb7"]

[node name="Player" type="CharacterBody3D" unique_id=1078232463]
script = ExtResource("1_3vyb7")

[node name="CollisionShape3D" type="CollisionShape3D" parent="." unique_id=1678793917]
shape = SubResource("CapsuleShape3D_u8vuu")

[node name="CameraPivot" type="Node3D" parent="." unique_id=1632973702]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1.5, 0)

[node name="SpringArm3D" type="SpringArm3D" parent="CameraPivot" unique_id=1415270466]
spring_length = 5.0

[node name="Camera3D" type="Camera3D" parent="CameraPivot/SpringArm3D" unique_id=46079625]
current = true

[node name="VisualRoot" type="Node3D" parent="." unique_id=1784932585]

[node name="MeshInstance3D" type="MeshInstance3D" parent="VisualRoot" unique_id=1741120165]
mesh = SubResource("CapsuleMesh_3vyb7")
```

### FILE: `res://scenes/world.tscn`

- Category: Scenes
- Size: 2.61 KB

```text
[gd_scene format=3 uid="uid://8pn2eeeabevy"]

[ext_resource type="PackedScene" uid="uid://4uvs3coswuum" path="res://scenes/player.tscn" id="1_nnsk1"]
[ext_resource type="Script" uid="uid://bykuv00glkat0" path="res://scenes/island_generator.gd" id="2_rwgxs"]
[ext_resource type="Script" uid="uid://6ivclyqpxrs2" path="res://scenes/building_system.gd" id="3_4wyf3"]
[ext_resource type="Script" uid="uid://785cdpppsfvi" path="res://world_obstacle_registry.gd" id="4_k0juu"]
[ext_resource type="PackedScene" uid="uid://b02fe34rn77gb" path="res://scenes/hotbar_ui.tscn" id="5_71j4m"]
[ext_resource type="PackedScene" uid="uid://gygr77vdoe2n" path="res://scenes/inventory_ui.tscn" id="6_qfnet"]

[sub_resource type="PlaneMesh" id="PlaneMesh_e5uuo"]
size = Vector2(40, 40)

[sub_resource type="BoxShape3D" id="BoxShape3D_e5uuo"]
size = Vector3(40, 1, 40)

[sub_resource type="ProceduralSkyMaterial" id="ProceduralSkyMaterial_nnsk1"]

[sub_resource type="Sky" id="Sky_nnsk1"]
sky_material = SubResource("ProceduralSkyMaterial_nnsk1")

[sub_resource type="Environment" id="Environment_e5uuo"]
background_mode = 2
sky = SubResource("Sky_nnsk1")

[node name="World" type="Node3D" unique_id=1120592222]

[node name="Ground" type="StaticBody3D" parent="." unique_id=761868485]

[node name="MeshInstance3D" type="MeshInstance3D" parent="Ground" unique_id=575675063]
mesh = SubResource("PlaneMesh_e5uuo")

[node name="CollisionShape3D" type="CollisionShape3D" parent="Ground" unique_id=1082716223]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, -0.5, 0)
shape = SubResource("BoxShape3D_e5uuo")

[node name="DirectionalLight3D" type="DirectionalLight3D" parent="." unique_id=96041803]
transform = Transform3D(0.8660254, 0.35355338, -0.35355338, 0, 0.70710677, 0.70710677, 0.5, -0.6123724, 0.6123724, 0, 0, 0)

[node name="WorldEnvironment" type="WorldEnvironment" parent="." unique_id=390662142]
environment = SubResource("Environment_e5uuo")

[node name="Player" parent="." unique_id=1078232463 instance=ExtResource("1_nnsk1")]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 45, 0)

[node name="IslandGenerator" type="Node3D" parent="." unique_id=2141982728]
script = ExtResource("2_rwgxs")

[node name="BuildingSystem" type="Node3D" parent="." unique_id=789543768 node_paths=PackedStringArray("player_body")]
script = ExtResource("3_4wyf3")
player_body = NodePath("../Player")

[node name="WorldObstacleRegistry" type="Node3D" parent="." unique_id=847833353]
script = ExtResource("4_k0juu")

[node name="HotbarUI" parent="." unique_id=774887553 instance=ExtResource("5_71j4m")]

[node name="InventoryUI" parent="." unique_id=404715984 instance=ExtResource("6_qfnet")]
```

### FILE: `res://test_hotbar_system.gd`

- Category: Scripts
- Size: 1.14 KB

```text

extends SceneTree

const InventoryData = preload("res://inventory_data.gd")
const HotbarSystem = preload("res://hotbar_system.gd")

func _initialize() -> void:

	var inventory = InventoryData.new()
	var hotbar = HotbarSystem.new(inventory)

	print("\n========== HOTBAR TEST ==========")

	# Them vat pham
	inventory.add_item("wood", 50)
	inventory.add_item("stone", 20)

	# Test 1: Slot mac dinh
	print("Default slot: ", hotbar.get_selected_slot_index())

	# Test 2: Vat pham dang chon
	print("Selected item: ", hotbar.get_selected_item())

	# Test 3: Chon slot 2
	hotbar.select_slot(1)

	print("Selected slot: ", hotbar.get_selected_slot_index())
	print("Selected item: ", hotbar.get_selected_item())

	# Test 4: Chuyen slot tiep theo
	hotbar.select_next()

	print("After next: ", hotbar.get_selected_slot_index())

	# Test 5: Chuyen slot truoc do
	hotbar.select_previous()

	print("After previous: ", hotbar.get_selected_slot_index())

	# Test 6: Kiem tra gioi han
	print("Invalid selection: ", hotbar.select_slot(10))

	# Test 7: Kiem tra vat pham
	print("Has selected item: ", hotbar.has_selected_item())

	print("=================================")

	quit()
```

### FILE: `res://test_hotbar_system.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://7o0jybrwbrp5
```

### FILE: `res://test_inventory_data.gd`

- Category: Scripts
- Size: 987 B

```text

extends SceneTree

const InventoryData = preload("res://inventory_data.gd")

func _initialize() -> void:

	var inventory = InventoryData.new()

	print("\n========== INVENTORY TEST ==========")

	# Test 1: Kiem tra 36 slot
	print("Slot count: ", inventory.slots.size())

	# Test 2: Them 150 Wood
	var remaining = inventory.add_item("wood", 150)

	print("Remaining: ", remaining)
	print("Wood count: ", inventory.get_item_count("wood"))

	# Test 3: Kiem tra stack
	print("Slot 0: ", inventory.get_slot(0))
	print("Slot 1: ", inventory.get_slot(1))

	# Test 4: Them 20 Stone
	inventory.add_item("stone", 20)

	print("Stone count: ", inventory.get_item_count("stone"))

	# Test 5: Xoa 30 Wood
	var removed = inventory.remove_item("wood", 30)

	print("Remove successful: ", removed)
	print("Wood after removal: ", inventory.get_item_count("wood"))

	# Test 6: Kiem tra slot trong
	print("Has empty slot: ", inventory.has_empty_slot())

	print("===================================")

	quit()
```

### FILE: `res://test_inventory_data.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://b31bdxqoax1bd
```

### FILE: `res://test_item_database.gd`

- Category: Scripts
- Size: 515 B

```text

extends SceneTree

const ItemDatabase = preload("res://item_database.gd")

func _initialize() -> void:

	print("========== ITEM DATABASE TEST ==========")

	print("All items: ", ItemDatabase.get_all_item_ids())

	print("Wood data: ", ItemDatabase.get_item("wood"))

	print("Stone exists: ", ItemDatabase.has_item("stone"))

	print("Wood max stack: ", ItemDatabase.get_max_stack("wood"))

	print("Unknown item: ", ItemDatabase.get_item("unknown_item"))

	print("=========================================")

	quit()
```

### FILE: `res://test_item_database.gd.uid`

- Category: Data
- Size: 20 B

```text
uid://dqefm0xig87gt
```

### FILE: `res://vegetation_generator.gd`

- Category: Scripts
- Size: 7.97 KB

```text

extends Node3D

var island_generator: Object
var biome_generator: Object
var obstacle_registry: Node

var world_seed: int = 12345
var map_size: float = 1024.0

var rng := RandomNumberGenerator.new()

var trunk_material := StandardMaterial3D.new()

var grass_script = preload(
	"res://grass_generator.gd"
)


# ==========================================
# KHOI TAO
# ==========================================

func setup(
	island: Object,
	biome: Object,
	seed_value: int,
	world_size: float
) -> void:

	island_generator = island
	biome_generator = biome

	world_seed = seed_value
	map_size = world_size

	rng.seed = world_seed + 5000

	setup_materials()

	# Ket noi WorldObstacleRegistry
	obstacle_registry = island_generator.obstacle_registry


func setup_materials() -> void:

	trunk_material.albedo_color = Color(
		0.30, 0.16, 0.075
	)

	trunk_material.roughness = 1.0


# ==========================================
# SINH THUC VAT
# ==========================================

func generate() -> void:

	var attempts: int = 700
	var spawned: int = 0
	var registered: int = 0

	var spawn_radius: float = map_size * 0.40

	for i in range(attempts):

		var angle: float = rng.randf_range(0.0, TAU)

		var distance: float = sqrt(
			rng.randf()
		) * spawn_radius

		var x: float = cos(angle) * distance
		var z: float = sin(angle) * distance

		var height: float = float(
			island_generator.call(
				"get_height", x, z
			)
		)

		# Khong trong cay duoi nuoc
		if height < 6.0:
			continue

		# Kiem tra do doc
		var height_x: float = float(
			island_generator.call(
				"get_height", x + 5.0, z
			)
		)

		var height_z: float = float(
			island_generator.call(
				"get_height", x, z + 5.0
			)
		)

		if absf(height_x - height) > 8.0:
			continue

		if absf(height_z - height) > 8.0:
			continue

		# Lay biome
		var biome_id: int = int(
			biome_generator.call(
				"get_biome", x, z, height
			)
		)

		var spawn_chance: float = get_spawn_chance(
			biome_id
		)

		if rng.randf() > spawn_chance:
			continue

		var tree_position := Vector3(
			x,
			height,
			z
		)

		var tree_scale: float = create_tree(
			tree_position,
			biome_id
		)

		spawned += 1

		# Dang ky cay vao Registry
		if obstacle_registry != null:

			var obstacle_radius: float = (
				get_tree_obstacle_radius(biome_id)
				* tree_scale
			)

			obstacle_registry.register_obstacle(
				tree_position,
				obstacle_radius,
				"tree"
			)

			registered += 1

	print("Vegetation created: ", spawned, " trees")
	print("Trees registered: ", registered)


# ==========================================
# BAN KINH CHIEM CHO CUA CAY
# ==========================================

func get_tree_obstacle_radius(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 2.1

		1: # FOREST
			return 1.9

		2: # MOUNTAIN
			return 1.3

		3: # SWAMP
			return 1.7

	return 1.5


# ==========================================
# MAT DO CAY THEO BIOME
# ==========================================

func get_spawn_chance(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 0.15

		1: # FOREST
			return 0.80

		2: # MOUNTAIN
			return 0.04

		3: # SWAMP
			return 0.35

	return 0.0


# ==========================================
# TAO THAN CAY
# ==========================================

func create_trunk(
	parent: Node3D,
	height: float,
	width: float
) -> void:

	var mesh := CylinderMesh.new()

	mesh.top_radius = width * 0.65
	mesh.bottom_radius = width
	mesh.height = height
	mesh.radial_segments = 7

	var trunk := MeshInstance3D.new()

	trunk.mesh = mesh
	trunk.material_override = trunk_material
	trunk.position.y = height * 0.5

	parent.add_child(trunk)


# ==========================================
# TAO TAN LA HINH CAU
# ==========================================

func create_leaf_sphere(
	parent: Node3D,
	position: Vector3,
	scale_value: Vector3,
	color: Color
) -> void:

	var mesh := SphereMesh.new()

	mesh.radius = 1.0
	mesh.height = 2.0
	mesh.radial_segments = 8
	mesh.rings = 5

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0

	var leaves := MeshInstance3D.new()

	leaves.mesh = mesh
	leaves.material_override = material
	leaves.position = position
	leaves.scale = scale_value

	parent.add_child(leaves)


# ==========================================
# TAO TAN LA HINH CHOP
# ==========================================

func create_leaf_cone(
	parent: Node3D,
	position: Vector3,
	height: float,
	radius: float,
	color: Color
) -> void:

	var mesh := CylinderMesh.new()

	mesh.top_radius = 0.0
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 7

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0

	var leaves := MeshInstance3D.new()

	leaves.mesh = mesh
	leaves.material_override = material
	leaves.position = position

	parent.add_child(leaves)


# ==========================================
# TAO CAY THEO BIOME
# ==========================================

func create_tree(
	tree_position: Vector3,
	biome_id: int
) -> float:

	var tree := Node3D.new()
	tree.name = "Tree"

	tree.position = tree_position

	var tree_scale: float = rng.randf_range(
		0.85, 1.20
	)

	tree.scale = Vector3.ONE * tree_scale

	match biome_id:

		0:
			create_grassland_tree(tree)

		1:
			create_forest_tree(tree)

		2:
			create_mountain_tree(tree)

		3:
			create_swamp_tree(tree)

	add_child(tree)

	return tree_scale


# ==========================================
# GRASSLAND TREE
# Cay thap, tan rong
# ==========================================

func create_grassland_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(3.0, 4.0)

	create_trunk(tree, height, 0.32)

	var color := Color(
		0.34, 0.66, 0.20
	)

	var canopy_size: float = rng.randf_range(
		1.7, 2.1
	)

	create_leaf_sphere(
		tree,
		Vector3(0, height + 0.3, 0),
		Vector3(
			canopy_size,
			1.15,
			canopy_size
		),
		color
	)


# ==========================================
# FOREST TREE
# Cay cao, tan day
# ==========================================

func create_forest_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(5.0, 7.0)

	create_trunk(tree, height, 0.28)

	var color := Color(
		0.07, 0.28, 0.09
	)

	# Tan chinh
	create_leaf_sphere(
		tree,
		Vector3(0, height + 0.8, 0),
		Vector3(1.45, 1.6, 1.45),
		color
	)

	# Tan phu
	create_leaf_sphere(
		tree,
		Vector3(0.7, height + 0.4, 0.2),
		Vector3(0.9, 1.1, 0.9),
		color.lightened(0.08)
	)

	create_leaf_sphere(
		tree,
		Vector3(-0.65, height + 0.5, -0.3),
		Vector3(0.95, 1.0, 0.95),
		color.darkened(0.05)
	)


# ==========================================
# MOUNTAIN TREE
# Cay thong nho
# ==========================================

func create_mountain_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(3.5, 5.0)

	create_trunk(tree, height, 0.22)

	var color := Color(
		0.18, 0.38, 0.23
	)

	# Tang la thong
	create_leaf_cone(
		tree,
		Vector3(0, height * 0.55, 0),
		height * 0.55,
		1.3,
		color
	)

	create_leaf_cone(
		tree,
		Vector3(0, height * 0.85, 0),
		height * 0.48,
		0.95,
		color.lightened(0.08)
	)

	create_leaf_cone(
		tree,
		Vector3(0, height * 1.15, 0),
		height * 0.42,
		0.62,
		color
	)


# ==========================================
# SWAMP TREE
# Than nghieng, tan thua
# ==========================================

func create_swamp_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(4.0, 5.5)

	var trunk_mesh := CylinderMesh.new()

	trunk_mesh.top_radius = 0.16
	trunk_mesh.bottom_radius = 0.40
	trunk_mesh.height = height
	trunk_mesh.radial_segments = 7

	var trunk := MeshInstance3D.new()

	trunk.mesh = trunk_mesh
	trunk.material_override = trunk_material

	# Than cay nghieng
	trunk.position = Vector3(
		0.3,
		height * 0.5,
		0
	)

	trunk.rotation.z = deg_to_rad(-12.0)

	tree.add_child(trunk)

	var color := Color(
		0.25, 0.34, 0.10
	)

	# Tan la khong deu
	create_leaf_sphere(
		tree,
		Vector3(0.3, height + 0.2, 0),
		Vector3(1.5, 0.8, 1.3),
		color
	)

	create_leaf_sphere(
		tree,
		Vector3(-0.8, height + 0.5, 0.3),
		Vector3(0.85, 0.65, 0.8),
		color.lightened(0.1)
	)
```

### FILE: `res://vegetation_generator.gd.uid`

- Category: Data
- Size: 18 B

```text
uid://u68kdlimdbt
```

### FILE: `res://world_obstacle_registry.gd`

- Category: Scripts
- Size: 1.56 KB

```text

extends Node

# ==========================================
# WORLD OBSTACLE REGISTRY
# ==========================================

var obstacles: Array[Dictionary] = []


# ==========================================
# DANG KY VAT CAN
# ==========================================

func register_obstacle(
	position: Vector3,
	radius: float,
	obstacle_type: String
) -> void:

	obstacles.append({
		"position": Vector2(position.x, position.z),
		"radius": radius,
		"type": obstacle_type
	})


# ==========================================
# KIEM TRA KHU VUC BI CHAN
# ==========================================

func is_area_blocked(
	position: Vector3,
	check_radius: float
) -> bool:

	var check_position := Vector2(
		position.x,
		position.z
	)

	for obstacle in obstacles:

		var obstacle_position: Vector2 = obstacle["position"]
		var obstacle_radius: float = obstacle["radius"]
		var obstacle_type: String = obstacle["type"]

		var distance: float = check_position.distance_to(
			obstacle_position
		)

		# San go: chi chan neu trung o luoi
		# Cho phep dat san canh nhau
		if obstacle_type == "floor":

			if distance < check_radius:
				return true

		# Cay, da va vat can khac
		else:

			if distance < check_radius + obstacle_radius:
				return true

	return false


# ==========================================
# XOA DU LIEU
# ==========================================

func clear_obstacles() -> void:

	obstacles.clear()


# ==========================================
# DEM VAT CAN
# ==========================================

func get_obstacle_count() -> int:

	return obstacles.size()
```

### FILE: `res://world_obstacle_registry.gd.uid`

- Category: Data
- Size: 19 B

```text
uid://785cdpppsfvi
```

## 12. UNREADABLE FILES

All analyzed files were read successfully.

## 13. ANALYSIS SUMMARY

- Total files: 59
- Text files: 58
- Non-text files: 1
- Total size: 148.06 KB
- Detected references: 30
- Missing references: 0
- Duplicate classes: 0
- Analyzed scripts: 23
- Analyzed scenes: 8
- Unreadable files: 0
- Detected internal function calls: 258
- Detected receiver method calls: 816
- Resolved cross-script calls: 12
- Unresolved receiver calls: 804
- Script relationships: 23
- Excluded directories: [".godot", ".git", ".import", "__pycache__"]
