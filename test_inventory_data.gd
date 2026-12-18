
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
