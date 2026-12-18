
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
