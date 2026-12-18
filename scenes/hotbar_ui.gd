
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
