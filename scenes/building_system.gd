
extends Node3D

@export var player_body: CollisionObject3D
@export var rotation_speed: float = 90.0
@export var grid_size: float = 1.0

var camera: Camera3D
var obstacle_registry: Node

var build_mode_active: bool = false

var preview: MeshInstance3D
var preview_material: StandardMaterial3D

var preview_rotation: float = 0.0
var placement_valid: bool = false

var placement_check_radius: float = 0.7072

var placed_floor_count: int = 0


# ==========================================
# KHOI TAO
# ==========================================

func _ready() -> void:

	if player_body != null:
		camera = player_body.find_child(
			"Camera3D",
			true,
			false
		) as Camera3D

	if camera == null:
		push_error("Building System: Cannot find Camera3D inside Player!")
		return

	obstacle_registry = get_parent().get_node_or_null(
		"WorldObstacleRegistry"
	)

	if obstacle_registry == null:
		push_error("Building System: WorldObstacleRegistry not found!")
		return

	create_preview()

	print("Building System initialized!")
	print("Obstacle Registry connected!")


# ==========================================
# TAO VAT THE XEM TRUOC
# ==========================================

func create_preview() -> void:

	preview = MeshInstance3D.new()
	preview.name = "BuildPreview"

	var box := BoxMesh.new()
	box.size = Vector3(1.0, 0.2, 1.0)

	preview.mesh = box

	preview_material = StandardMaterial3D.new()

	preview_material.albedo_color = Color(
		0.2, 0.9, 0.3, 0.45
	)

	preview_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	preview_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	preview_material.cull_mode = BaseMaterial3D.CULL_DISABLED

	preview.material_override = preview_material
	preview.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	preview.visible = false

	add_child(preview)


# ==========================================
# NHAN INPUT
# ==========================================

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventKey:

		if event.pressed and not event.echo:

			if event.keycode == KEY_B:

				build_mode_active = not build_mode_active
				preview.visible = build_mode_active

				if build_mode_active:
					print("Build Mode: ON")
				else:
					print("Build Mode: OFF")

	# Dat san bang chuot trai
	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:

				if build_mode_active:
					if placement_valid and preview.visible:
						place_floor()


# ==========================================
# CAP NHAT BUILD PREVIEW
# ==========================================

func _process(delta: float) -> void:

	if not build_mode_active:
		return

	if Input.is_key_pressed(KEY_R):

		preview_rotation += deg_to_rad(
			rotation_speed
		) * delta

		if preview_rotation >= TAU:
			preview_rotation = fposmod(
				preview_rotation,
				TAU
			)

	update_preview()


# ==========================================
# GRID SNAP
# ==========================================

func snap_to_grid(value: float) -> float:

	return floorf(
		value / grid_size
	) * grid_size + grid_size * 0.5


# ==========================================
# KIEM TRA VI TRI XAY DUNG
# ==========================================

func validate_placement(position: Vector3) -> bool:

	if obstacle_registry == null:
		return false

	var blocked: bool = obstacle_registry.is_area_blocked(
		position,
		placement_check_radius
	)

	return not blocked


# ==========================================
# CAP NHAT MAU PREVIEW
# ==========================================

func update_preview_color() -> void:

	if placement_valid:

		preview_material.albedo_color = Color(
			0.2, 0.9, 0.3, 0.45
		)

	else:

		preview_material.albedo_color = Color(
			0.95, 0.12, 0.12, 0.55
		)


# ==========================================
# TIM VI TRI TREN MAT DAT
# ==========================================

func update_preview() -> void:

	if camera == null:
		preview.visible = false
		return

	var ray_origin: Vector3 = camera.global_position
	var ray_direction: Vector3 = -camera.global_basis.z

	var ray_end: Vector3 = ray_origin + ray_direction * 2000.0

	var query := PhysicsRayQueryParameters3D.create(
		ray_origin,
		ray_end
	)

	query.collision_mask = 1

	if player_body != null:
		query.exclude = [player_body.get_rid()]

	var space_state := get_world_3d().direct_space_state
	var result := space_state.intersect_ray(query)

	if result.is_empty():

		preview.visible = false
		placement_valid = false
		return

	var hit_position: Vector3 = result["position"]

	var snapped_x: float = snap_to_grid(
		hit_position.x
	)

	var snapped_z: float = snap_to_grid(
		hit_position.z
	)

	var snapped_position := Vector3(
		snapped_x,
		hit_position.y + 0.1,
		snapped_z
	)

	preview.global_position = snapped_position

	preview.global_rotation = Vector3(
		0.0,
		preview_rotation,
		0.0
	)

	placement_valid = validate_placement(
		snapped_position
	)

	update_preview_color()

	preview.visible = true


# ==========================================
# DAT SAN GO THAT
# ==========================================

func place_floor() -> void:

	if not placement_valid:
		return

	# Tao StaticBody3D
	var floor_body := StaticBody3D.new()

	floor_body.name = "WoodFloor"

	# Tao mesh
	var floor_mesh := BoxMesh.new()

	floor_mesh.size = Vector3(
		1.0,
		0.2,
		1.0
	)

	var mesh_instance := MeshInstance3D.new()

	mesh_instance.name = "Mesh"
	mesh_instance.mesh = floor_mesh

	# Vat lieu go
	var wood_material := StandardMaterial3D.new()

	wood_material.albedo_color = Color(
		0.48,
		0.27,
		0.12
	)

	wood_material.roughness = 1.0

	mesh_instance.material_override = wood_material

	floor_body.add_child(mesh_instance)

	# Tao va cham vat ly
	var collision := CollisionShape3D.new()

	var box_shape := BoxShape3D.new()

	box_shape.size = Vector3(
		1.0,
		0.2,
		1.0
	)

	collision.shape = box_shape

	floor_body.add_child(collision)

	# Them vao World
	get_tree().current_scene.add_child(
		floor_body
	)

	# Dat vi tri va goc xoay
	floor_body.global_position = preview.global_position
	floor_body.global_rotation = preview.global_rotation

	# Dang ky san vao Registry
	obstacle_registry.register_obstacle(
		floor_body.global_position,
		placement_check_radius,
		"floor"
	)

	placed_floor_count += 1

	print(
		"Wood floor placed! Total: ",
		placed_floor_count
	)
