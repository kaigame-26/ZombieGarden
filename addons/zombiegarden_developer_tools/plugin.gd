
@tool
extends EditorPlugin

const ProjectScanner = preload(
	"res://addons/zombiegarden_developer_tools/modules/project_scanner.gd"
)

var tools_panel: VBoxContainer


func _enter_tree() -> void:
	_create_tools_panel()


func _exit_tree() -> void:
	if tools_panel:
		remove_control_from_docks(tools_panel)
		tools_panel.queue_free()
		tools_panel = null


func _create_tools_panel() -> void:
	tools_panel = VBoxContainer.new()
	tools_panel.name = "ZombieGarden Tools"
	tools_panel.custom_minimum_size = Vector2(220, 300)

	var title := Label.new()
	title.text = "ZOMBIE GARDEN TOOLS"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tools_panel.add_child(title)

	tools_panel.add_child(HSeparator.new())

	_create_button("Scene Generator")
	_create_button("UI Generator")
	_create_button("Scan Project", _on_scan_project_pressed)
	_create_button("Project Validator")
	_create_button("Project Utilities")

	add_control_to_dock(DOCK_SLOT_LEFT_UL, tools_panel)


func _create_button(
	button_text: String,
	callback: Callable = Callable()
) -> void:
	var button := Button.new()
	button.text = button_text
	button.custom_minimum_size = Vector2(0, 35)

	if callback.is_valid():
		button.pressed.connect(callback)

	tools_panel.add_child(button)


func _on_scan_project_pressed() -> void:
	var scanner = ProjectScanner.new()
	scanner.scan_project()

	print("ZombieGarden: Project Scanner finished.")
