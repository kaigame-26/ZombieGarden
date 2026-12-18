
extends CharacterBody3D

@export var walk_speed: float = 5.0
@export var run_speed: float = 9.0
@export var jump_velocity: float = 4.5
@export var mouse_sensitivity: float = 0.003
@export var rotation_speed: float = 10.0

# Developer Mode
@export var fly_speed: float = 18.0
@export var fly_boost_speed: float = 45.0

var gravity: float = 9.8
var developer_mode: bool = false

# Luu collision ban dau
var original_collision_layer: int
var original_collision_mask: int

@onready var camera_pivot: Node3D = $CameraPivot
@onready var spring_arm: SpringArm3D = $CameraPivot/SpringArm3D
@onready var visual_root: Node3D = $VisualRoot


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	original_collision_layer = collision_layer
	original_collision_mask = collision_mask


# ==========================================
# INPUT
# ==========================================

func _unhandled_input(event: InputEvent) -> void:

	# Bat / tat Developer Mode bang F3
	if event is InputEventKey:
		if event.pressed and not event.echo:
			if event.keycode == KEY_F3:
				toggle_developer_mode()

	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			camera_pivot.rotation.y -= (
				event.relative.x * mouse_sensitivity
			)

			spring_arm.rotation.x -= (
				event.relative.y * mouse_sensitivity
			)

			spring_arm.rotation.x = clampf(
				spring_arm.rotation.x,
				deg_to_rad(-60),
				deg_to_rad(60)
			)

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


# ==========================================
# BAT / TAT DEVELOPER MODE
# ==========================================

func toggle_developer_mode() -> void:

	developer_mode = not developer_mode

	velocity = Vector3.ZERO

	if developer_mode:
		# Tat va cham de bay xuyen dia hinh
		collision_layer = 0
		collision_mask = 0

		print("DEVELOPER MODE: ON")
		print("Fly mode enabled!")

	else:
		# Khoi phuc va cham ban dau
		collision_layer = original_collision_layer
		collision_mask = original_collision_mask

		print("DEVELOPER MODE: OFF")
		print("Survival mode enabled!")


# ==========================================
# PHYSICS
# ==========================================

func _physics_process(delta: float) -> void:

	# Neu dang Developer Mode
	if developer_mode:
		process_flight(delta)
		return

	# Neu khong thi chay Survival Mode
	process_survival(delta)


# ==========================================
# SURVIVAL MOVEMENT
# ==========================================

func process_survival(delta: float) -> void:

	# Trong luc
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Nhay
	if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = jump_velocity

	# Nhan WASD
	var input_dir := Vector2.ZERO

	if Input.is_key_pressed(KEY_A):
		input_dir.x -= 1

	if Input.is_key_pressed(KEY_D):
		input_dir.x += 1

	if Input.is_key_pressed(KEY_W):
		input_dir.y -= 1

	if Input.is_key_pressed(KEY_S):
		input_dir.y += 1

	input_dir = input_dir.normalized()

	# Lay huong camera
	var yaw := camera_pivot.rotation.y

	var forward := Vector3(-sin(yaw), 0, -cos(yaw))
	var right := Vector3(cos(yaw), 0, -sin(yaw))

	# Di chuyen theo camera
	var direction := right * input_dir.x + forward * -input_dir.y
	direction = direction.normalized()

	# Toc do
	var current_speed := walk_speed

	if Input.is_key_pressed(KEY_CTRL):
		current_speed = run_speed

	velocity.x = direction.x * current_speed
	velocity.z = direction.z * current_speed

	# Xoay hinh anh nhan vat
	rotate_visual(direction, delta)

	move_and_slide()


# ==========================================
# DEVELOPER FLIGHT
# ==========================================


func process_flight(delta: float) -> void:

	# Nhan WASD
	var input_dir := Vector2.ZERO

	if Input.is_key_pressed(KEY_A):
		input_dir.x -= 1

	if Input.is_key_pressed(KEY_D):
		input_dir.x += 1

	if Input.is_key_pressed(KEY_W):
		input_dir.y -= 1

	if Input.is_key_pressed(KEY_S):
		input_dir.y += 1

	input_dir = input_dir.normalized()

	# Lay huong camera
	var yaw := camera_pivot.rotation.y

	var forward := Vector3(-sin(yaw), 0, -cos(yaw))
	var right := Vector3(cos(yaw), 0, -sin(yaw))

	var direction := right * input_dir.x + forward * -input_dir.y

	# Bay len va xuong
	if Input.is_key_pressed(KEY_SPACE):
		direction.y += 1.0

	if Input.is_key_pressed(KEY_SHIFT):
		direction.y -= 1.0

	if direction.length() > 0.0:
		direction = direction.normalized()

	# Ctrl de tang toc bay
	var current_speed := fly_speed

	if Input.is_key_pressed(KEY_CTRL):
		current_speed = fly_boost_speed

	velocity = direction * current_speed

	# Xoay nhan vat theo huong bay ngang
	var horizontal_direction := Vector3(
		direction.x,
		0.0,
		direction.z
	)

	rotate_visual(horizontal_direction, delta)

	move_and_slide()



# ==========================================
# XOAY NHAN VAT
# ==========================================

func rotate_visual(direction: Vector3, delta: float) -> void:

	if direction.length() > 0.1:
		var target_rotation := atan2(
			-direction.x,
			-direction.z
		)

		visual_root.rotation.y = lerp_angle(
			visual_root.rotation.y,
			target_rotation,
			minf(rotation_speed * delta, 1.0)
		)
