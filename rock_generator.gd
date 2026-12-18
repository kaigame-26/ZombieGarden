
extends Node3D

var island_generator: Object
var biome_generator: Object
var obstacle_registry: Node

var world_seed: int = 12345
var map_size: float = 1024.0

var rng := RandomNumberGenerator.new()

@export var rock_attempts: int = 5000

var rock_mesh: SphereMesh
var rock_materials: Array[StandardMaterial3D] = []


# ==========================================
# KHOI TAO
# ==========================================

func setup(
	island: Object,
	biome: Object,
	seed_value: int,
	world_size: float
) -> void:

	island_generator = island
	biome_generator = biome

	world_seed = seed_value
	map_size = world_size

	rng.seed = world_seed + 7000

	# Ket noi Registry
	obstacle_registry = island_generator.obstacle_registry

	setup_materials()
	setup_rock_mesh()


# ==========================================
# VAT LIEU DA
# ==========================================

func setup_materials() -> void:

	rock_materials.clear()

	# Grassland
	rock_materials.append(
		create_material(Color(0.43, 0.43, 0.40))
	)

	# Forest
	rock_materials.append(
		create_material(Color(0.30, 0.32, 0.29))
	)

	# Mountain
	rock_materials.append(
		create_material(Color(0.48, 0.47, 0.44))
	)

	# Swamp
	rock_materials.append(
		create_material(Color(0.25, 0.29, 0.25))
	)


func create_material(color: Color) -> StandardMaterial3D:

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0

	return material


# ==========================================
# TAO MESH DA LOW POLY
# ==========================================

func setup_rock_mesh() -> void:

	rock_mesh = SphereMesh.new()

	rock_mesh.radius = 0.5
	rock_mesh.height = 0.8

	rock_mesh.radial_segments = 7
	rock_mesh.rings = 4


# ==========================================
# LAY DO CAO BE MAT
# ==========================================

func get_ground_height(x: float, z: float) -> float:

	return float(
		island_generator.call(
			"get_surface_height",
			x,
			z
		)
	)


# ==========================================
# SINH DA
# ==========================================

func generate() -> void:

	var instances_by_biome: Array[Array] = [
		[],
		[],
		[],
		[]
	]

	var spawn_radius: float = map_size * 0.40

	var total_registered: int = 0

	for i in range(rock_attempts):

		var angle: float = rng.randf_range(0.0, TAU)

		var distance: float = sqrt(
			rng.randf()
		) * spawn_radius

		var x: float = cos(angle) * distance
		var z: float = sin(angle) * distance

		# Lay do cao thuc te tren mesh
		var height: float = get_ground_height(x, z)

		# Khong sinh da duoi nuoc hoac tren bai cat
		if height < 8.0:
			continue

		# Kiem tra do doc tren be mat mesh
		var height_x: float = get_ground_height(
			x + 3.0,
			z
		)

		var height_z: float = get_ground_height(
			x,
			z + 3.0
		)

		if absf(height_x - height) > 8.0:
			continue

		if absf(height_z - height) > 8.0:
			continue

		# Xac dinh biome
		var biome_id: int = int(
			biome_generator.call(
				"get_biome",
				x,
				z,
				height
			)
		)

		if biome_id < 0 or biome_id > 3:
			continue

		if rng.randf() > get_rock_chance(biome_id):
			continue

		# Kich thuoc da ngau nhien
		var scale_x: float = rng.randf_range(0.8, 1.8)
		var scale_y: float = rng.randf_range(0.7, 1.5)
		var scale_z: float = rng.randf_range(0.8, 1.7)

		var rock_scale := Vector3(
			scale_x,
			scale_y,
			scale_z
		)

		var rotation_y: float = rng.randf_range(
			0.0,
			TAU
		)

		var basis := Basis(
			Vector3.UP,
			rotation_y
		).scaled(rock_scale)

		# Day da chim nhe vao mat dat
		var position := Vector3(
			x,
			height + scale_y * 0.36,
			z
		)

		var transform := Transform3D(
			basis,
			position
		)

		instances_by_biome[biome_id].append(transform)

		# Dang ky da vao Registry
		if obstacle_registry != null:

			var obstacle_radius: float = (
				maxf(scale_x, scale_z) * 0.5
			)

			obstacle_registry.register_obstacle(
				position,
				obstacle_radius,
				"rock"
			)

			total_registered += 1

	# Tao MultiMesh theo biome
	var total_rocks: int = 0

	for biome_id in range(4):

		var transforms: Array = instances_by_biome[biome_id]

		if transforms.is_empty():
			continue

		create_rock_batch(
			biome_id,
			transforms
		)

		total_rocks += transforms.size()

	print("Rocks created: ", total_rocks)
	print("Rocks registered: ", total_registered)


# ==========================================
# MAT DO DA THEO BIOME
# ==========================================

func get_rock_chance(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 0.12

		1: # FOREST
			return 0.18

		2: # MOUNTAIN
			return 0.65

		3: # SWAMP
			return 0.08

	return 0.0


# ==========================================
# TAO MULTIMESH
# ==========================================

func create_rock_batch(
	biome_id: int,
	transforms: Array
) -> void:

	var multimesh := MultiMesh.new()

	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = rock_mesh
	multimesh.instance_count = transforms.size()

	for i in range(transforms.size()):

		multimesh.set_instance_transform(
			i,
			transforms[i]
		)

	var instance := MultiMeshInstance3D.new()

	instance.name = "Rocks_Biome_" + str(biome_id)
	instance.multimesh = multimesh
	instance.material_override = rock_materials[biome_id]

	add_child(instance)
