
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
