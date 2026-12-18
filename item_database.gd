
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
