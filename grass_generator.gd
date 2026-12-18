
extends Node3D

var island_generator: Object
var biome_generator: Object

var world_seed: int = 12345
var map_size: float = 1024.0

var rng := RandomNumberGenerator.new()

@export var grass_attempts: int = 24000

var grass_mesh: ArrayMesh
var grass_materials: Array[StandardMaterial3D] = []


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

	rng.seed = world_seed + 6000

	setup_materials()
	setup_grass_mesh()


# ==========================================
# VAT LIEU CO
# ==========================================

func setup_materials() -> void:

	grass_materials.clear()

	grass_materials.append(
		create_material(Color(0.38, 0.72, 0.20))
	)

	grass_materials.append(
		create_material(Color(0.12, 0.38, 0.12))
	)

	grass_materials.append(
		create_material(Color(0.35, 0.48, 0.25))
	)

	grass_materials.append(
		create_material(Color(0.30, 0.39, 0.12))
	)


func create_material(color: Color) -> StandardMaterial3D:

	var material := StandardMaterial3D.new()

	material.albedo_color = color
	material.roughness = 1.0
	material.cull_mode = BaseMaterial3D.CULL_DISABLED

	return material


# ==========================================
# TAO MESH BUI CO
# ==========================================

func setup_grass_mesh() -> void:

	var surface := SurfaceTool.new()

	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	add_grass_blade(surface, 0.0)
	add_grass_blade(surface, 45.0)
	add_grass_blade(surface, 90.0)
	add_grass_blade(surface, 135.0)

	surface.generate_normals()

	grass_mesh = surface.commit()


func add_grass_blade(
	surface: SurfaceTool,
	angle_degrees: float
) -> void:

	var angle: float = deg_to_rad(angle_degrees)

	var direction := Vector3(
		cos(angle),
		0.0,
		sin(angle)
	)

	var side := Vector3(
		-direction.z,
		0.0,
		direction.x
	)

	var half_width: float = rng.randf_range(0.09, 0.14)
	var blade_height: float = rng.randf_range(0.75, 1.10)

	var bottom_left := -side * half_width
	var bottom_right := side * half_width

	var bend := direction * rng.randf_range(0.10, 0.20)

	var top_left := bend - side * half_width * 0.25
	var top_right := bend + side * half_width * 0.25

	top_left.y = blade_height
	top_right.y = blade_height * rng.randf_range(0.92, 1.0)

	# Tam giac thu nhat
	surface.set_uv(Vector2(0, 1))
	surface.add_vertex(bottom_left)

	surface.set_uv(Vector2(1, 1))
	surface.add_vertex(bottom_right)

	surface.set_uv(Vector2(1, 0))
	surface.add_vertex(top_right)

	# Tam giac thu hai
	surface.set_uv(Vector2(0, 1))
	surface.add_vertex(bottom_left)

	surface.set_uv(Vector2(1, 0))
	surface.add_vertex(top_right)

	surface.set_uv(Vector2(0, 0))
	surface.add_vertex(top_left)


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
# SINH CO
# ==========================================

func generate() -> void:

	var instances_by_biome: Array[Array] = [
		[],
		[],
		[],
		[]
	]

	var spawn_radius: float = map_size * 0.40

	for i in range(grass_attempts):

		var angle: float = rng.randf_range(0.0, TAU)

		var distance: float = sqrt(
			rng.randf()
		) * spawn_radius

		var x: float = cos(angle) * distance
		var z: float = sin(angle) * distance

		# Lay do cao thuc te tren mesh
		var height: float = get_ground_height(x, z)

		# Khong sinh co duoi nuoc hoac bai cat
		if height < 8.0:
			continue

		# Kiem tra do doc bang be mat mesh
		var height_x: float = get_ground_height(
			x + 3.0,
			z
		)

		var height_z: float = get_ground_height(
			x,
			z + 3.0
		)

		if absf(height_x - height) > 5.0:
			continue

		if absf(height_z - height) > 5.0:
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

		if rng.randf() > get_grass_chance(biome_id):
			continue

		# Vi tri chan co
		var position := Vector3(
			x,
			height + 0.025,
			z
		)

		var random_scale: float = rng.randf_range(
			0.80,
			1.40
		)

		var random_rotation: float = rng.randf_range(
			0.0,
			TAU
		)

		var transform := Transform3D(
			Basis(Vector3.UP, random_rotation).scaled(
				Vector3.ONE * random_scale
			),
			position
		)

		instances_by_biome[biome_id].append(transform)

	# Tao MultiMesh theo biome
	var total_grass: int = 0

	for biome_id in range(4):

		var transforms: Array = instances_by_biome[biome_id]

		if transforms.is_empty():
			continue

		create_grass_batch(
			biome_id,
			transforms
		)

		total_grass += transforms.size()

	print("Grass created: ", total_grass, " tufts")


# ==========================================
# MAT DO CO THEO BIOME
# ==========================================

func get_grass_chance(biome_id: int) -> float:

	match biome_id:

		0: # GRASSLAND
			return 0.95

		1: # FOREST
			return 0.72

		2: # MOUNTAIN
			return 0.38

		3: # SWAMP
			return 0.82

	return 0.0


# ==========================================
# TAO MULTIMESH
# ==========================================

func create_grass_batch(
	biome_id: int,
	transforms: Array
) -> void:

	var multimesh := MultiMesh.new()

	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = grass_mesh
	multimesh.instance_count = transforms.size()

	for i in range(transforms.size()):

		multimesh.set_instance_transform(
			i,
			transforms[i]
		)

	var instance := MultiMeshInstance3D.new()

	instance.name = "Grass_Biome_" + str(biome_id)
	instance.multimesh = multimesh
	instance.material_override = grass_materials[biome_id]

	add_child(instance)
