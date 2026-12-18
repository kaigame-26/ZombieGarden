
extends Node3D

var island_generator: Object
var biome_generator: Object
var obstacle_registry: Node

var world_seed: int = 12345
var map_size: float = 1024.0

var rng := RandomNumberGenerator.new()

var trunk_material := StandardMaterial3D.new()

var grass_script = preload(
	"res://grass_generator.gd"
)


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

	rng.seed = world_seed + 5000

	setup_materials()

	# Ket noi WorldObstacleRegistry
	obstacle_registry = island_generator.obstacle_registry


func setup_materials() -> void:

	trunk_material.albedo_color = Color(
		0.30, 0.16, 0.075
	)

	trunk_material.roughness = 1.0


# ==========================================
# SINH THUC VAT
# ==========================================

func generate() -> void:

	var attempts: int = 700
	var spawned: int = 0
	var registered: int = 0

	var spawn_radius: float = map_size * 0.40

	for i in range(attempts):

		var angle: float = rng.randf_range(0.0, TAU)

		var distance: float = sqrt(
			rng.randf()
		) * spawn_radius

		var x: float = cos(angle) * distance
		var z: float = sin(angle) * distance

		var height: float = float(
			island_generator.call(
				"get_height", x, z
			)
		)

		# Khong trong cay duoi nuoc
		if height < 6.0:
			continue

		# Kiem tra do doc
		var height_x: float = float(
			island_generator.call(
				"get_height", x + 5.0, z
			)
		)

		var height_z: float = float(
			island_generator.call(
				"get_height", x, z + 5.0
			)
		)

		if absf(height_x - height) > 8.0:
			continue

		if absf(height_z - height) > 8.0:
			continue

		# Lay biome
		var biome_id: int = int(
			biome_generator.call(
				"get_biome", x, z, height
			)
		)

		var spawn_chance: float = get_spawn_chance(
			biome_id
		)

		if rng.randf() > spawn_chance:
			continue

		var tree_position := Vector3(
			x,
			height,
			z
		)

		var tree_scale: float = create_tree(
			tree_position,
			biome_id
		)

		spawned += 1

		# Dang ky cay vao Registry
		if obstacle_registry != null:

			var obstacle_radius: float = (
				get_tree_obstacle_radius(biome_id)
				* tree_scale
			)

			obstacle_registry.register_obstacle(
				tree_position,
				obstacle_radius,
				"tree"
			)

			registered += 1

	print("Vegetation created: ", spawned, " trees")
	print("Trees registered: ", registered)


# ==========================================
# BAN KINH CHIEM CHO CUA CAY
# ==========================================

func get_tree_obstacle_radius(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 2.1

		1: # FOREST
			return 1.9

		2: # MOUNTAIN
			return 1.3

		3: # SWAMP
			return 1.7

	return 1.5


# ==========================================
# MAT DO CAY THEO BIOME
# ==========================================

func get_spawn_chance(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 0.15

		1: # FOREST
			return 0.80

		2: # MOUNTAIN
			return 0.04

		3: # SWAMP
			return 0.35

	return 0.0


# ==========================================
# TAO THAN CAY
# ==========================================

func create_trunk(
	parent: Node3D,
	height: float,
	width: float
) -> void:

	var mesh := CylinderMesh.new()

	mesh.top_radius = width * 0.65
	mesh.bottom_radius = width
	mesh.height = height
	mesh.radial_segments = 7

	var trunk := MeshInstance3D.new()

	trunk.mesh = mesh
	trunk.material_override = trunk_material
	trunk.position.y = height * 0.5

	parent.add_child(trunk)


# ==========================================
# TAO TAN LA HINH CAU
# ==========================================

func create_leaf_sphere(
	parent: Node3D,
	position: Vector3,
	scale_value: Vector3,
	color: Color
) -> void:

	var mesh := SphereMesh.new()

	mesh.radius = 1.0
	mesh.height = 2.0
	mesh.radial_segments = 8
	mesh.rings = 5

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0

	var leaves := MeshInstance3D.new()

	leaves.mesh = mesh
	leaves.material_override = material
	leaves.position = position
	leaves.scale = scale_value

	parent.add_child(leaves)


# ==========================================
# TAO TAN LA HINH CHOP
# ==========================================

func create_leaf_cone(
	parent: Node3D,
	position: Vector3,
	height: float,
	radius: float,
	color: Color
) -> void:

	var mesh := CylinderMesh.new()

	mesh.top_radius = 0.0
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 7

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0

	var leaves := MeshInstance3D.new()

	leaves.mesh = mesh
	leaves.material_override = material
	leaves.position = position

	parent.add_child(leaves)


# ==========================================
# TAO CAY THEO BIOME
# ==========================================

func create_tree(
	tree_position: Vector3,
	biome_id: int
) -> float:

	var tree := Node3D.new()
	tree.name = "Tree"

	tree.position = tree_position

	var tree_scale: float = rng.randf_range(
		0.85, 1.20
	)

	tree.scale = Vector3.ONE * tree_scale

	match biome_id:

		0:
			create_grassland_tree(tree)

		1:
			create_forest_tree(tree)

		2:
			create_mountain_tree(tree)

		3:
			create_swamp_tree(tree)

	add_child(tree)

	return tree_scale


# ==========================================
# GRASSLAND TREE
# Cay thap, tan rong
# ==========================================

func create_grassland_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(3.0, 4.0)

	create_trunk(tree, height, 0.32)

	var color := Color(
		0.34, 0.66, 0.20
	)

	var canopy_size: float = rng.randf_range(
		1.7, 2.1
	)

	create_leaf_sphere(
		tree,
		Vector3(0, height + 0.3, 0),
		Vector3(
			canopy_size,
			1.15,
			canopy_size
		),
		color
	)


# ==========================================
# FOREST TREE
# Cay cao, tan day
# ==========================================

func create_forest_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(5.0, 7.0)

	create_trunk(tree, height, 0.28)

	var color := Color(
		0.07, 0.28, 0.09
	)

	# Tan chinh
	create_leaf_sphere(
		tree,
		Vector3(0, height + 0.8, 0),
		Vector3(1.45, 1.6, 1.45),
		color
	)

	# Tan phu
	create_leaf_sphere(
		tree,
		Vector3(0.7, height + 0.4, 0.2),
		Vector3(0.9, 1.1, 0.9),
		color.lightened(0.08)
	)

	create_leaf_sphere(
		tree,
		Vector3(-0.65, height + 0.5, -0.3),
		Vector3(0.95, 1.0, 0.95),
		color.darkened(0.05)
	)


# ==========================================
# MOUNTAIN TREE
# Cay thong nho
# ==========================================

func create_mountain_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(3.5, 5.0)

	create_trunk(tree, height, 0.22)

	var color := Color(
		0.18, 0.38, 0.23
	)

	# Tang la thong
	create_leaf_cone(
		tree,
		Vector3(0, height * 0.55, 0),
		height * 0.55,
		1.3,
		color
	)

	create_leaf_cone(
		tree,
		Vector3(0, height * 0.85, 0),
		height * 0.48,
		0.95,
		color.lightened(0.08)
	)

	create_leaf_cone(
		tree,
		Vector3(0, height * 1.15, 0),
		height * 0.42,
		0.62,
		color
	)


# ==========================================
# SWAMP TREE
# Than nghieng, tan thua
# ==========================================

func create_swamp_tree(tree: Node3D) -> void:

	var height: float = rng.randf_range(4.0, 5.5)

	var trunk_mesh := CylinderMesh.new()

	trunk_mesh.top_radius = 0.16
	trunk_mesh.bottom_radius = 0.40
	trunk_mesh.height = height
	trunk_mesh.radial_segments = 7

	var trunk := MeshInstance3D.new()

	trunk.mesh = trunk_mesh
	trunk.material_override = trunk_material

	# Than cay nghieng
	trunk.position = Vector3(
		0.3,
		height * 0.5,
		0
	)

	trunk.rotation.z = deg_to_rad(-12.0)

	tree.add_child(trunk)

	var color := Color(
		0.25, 0.34, 0.10
	)

	# Tan la khong deu
	create_leaf_sphere(
		tree,
		Vector3(0.3, height + 0.2, 0),
		Vector3(1.5, 0.8, 1.3),
		color
	)

	create_leaf_sphere(
		tree,
		Vector3(-0.8, height + 0.5, 0.3),
		Vector3(0.85, 0.65, 0.8),
		color.lightened(0.1)
	)
