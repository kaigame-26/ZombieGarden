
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
