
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
