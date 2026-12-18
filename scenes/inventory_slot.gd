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
