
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
