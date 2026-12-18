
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
