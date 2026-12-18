
extends Node3D

@export var world_seed: int = 12345
@export var map_size: float = 1024.0
@export var resolution: int = 129

var edge_noise := FastNoiseLite.new()
var detail_noise := FastNoiseLite.new()
var mountain_noise := FastNoiseLite.new()

# WORLD OBSTACLE REGISTRY
var obstacle_registry: Node

# BIOME GENERATOR
var biome_generator = preload(
	"res://biome_generator.gd"
).new()

# VEGETATION GENERATOR
var vegetation_script = preload(
	"res://vegetation_generator.gd"
)

# GRASS GENERATOR
var grass_script = preload(
	"res://grass_generator.gd"
)

# ROCK GENERATOR
var rock_script = preload(
	"res://rock_generator.gd"
)


# ==========================================
# KHOI TAO THE GIOI
# ==========================================

func _ready() -> void:

	# Tim WorldObstacleRegistry trong World
	obstacle_registry = get_parent().get_node_or_null(
		"WorldObstacleRegistry"
	)

	if obstacle_registry == null:
		push_error("IslandGenerator: WorldObstacleRegistry not found!")
		return

	print("World Obstacle Registry connected!")

	setup_noise()

	# Khoi tao biome
	biome_generator.setup(world_seed)

	# Tao dia hinh va dai duong
	generate_island()
	create_ocean()

	# Tao cay
	var vegetation = vegetation_script.new()
	vegetation.name = "VegetationGenerator"
	add_child(vegetation)

	vegetation.setup(
		self,
		biome_generator,
		world_seed,
		map_size
	)

	vegetation.generate()

	# Tao co
	var grass = grass_script.new()
	grass.name = "GrassGenerator"
	add_child(grass)

	grass.setup(
		self,
		biome_generator,
		world_seed,
		map_size
	)

	grass.generate()

	# Tao da
	var rocks = rock_script.new()
	rocks.name = "RockGenerator"
	add_child(rocks)

	rocks.setup(
		self,
		biome_generator,
		world_seed,
		map_size
	)

	rocks.generate()


# ==========================================
# KHOI TAO NOISE
# ==========================================

func setup_noise() -> void:

	edge_noise.seed = world_seed
	edge_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	edge_noise.frequency = 1.0

	detail_noise.seed = world_seed + 1000
	detail_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	detail_noise.frequency = 1.0

	mountain_noise.seed = world_seed + 2000
	mountain_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	mountain_noise.frequency = 1.0


# ==========================================
# TAO DIA HINH DAO
# ==========================================

func generate_island() -> void:

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	var step: float = map_size / float(resolution - 1)
	var half_size: float = map_size / 2.0

	for z in range(resolution - 1):

		for x in range(resolution - 1):

			var x0: float = x * step - half_size
			var z0: float = z * step - half_size

			var x1: float = x0 + step
			var z1: float = z0 + step

			var a := Vector3(
				x0,
				get_height(x0, z0),
				z0
			)

			var b := Vector3(
				x1,
				get_height(x1, z0),
				z0
			)

			var c := Vector3(
				x0,
				get_height(x0, z1),
				z1
			)

			var d := Vector3(
				x1,
				get_height(x1, z1),
				z1
			)

			# Tam giac thu nhat
			add_terrain_vertex(surface, a)
			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, c)

			# Tam giac thu hai
			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, d)
			add_terrain_vertex(surface, c)

	# Tao normals
	surface.generate_normals()

	var island_mesh := surface.commit()

	# Hien thi dia hinh
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = "IslandMesh"
	mesh_instance.mesh = island_mesh

	var terrain_material := StandardMaterial3D.new()
	terrain_material.vertex_color_use_as_albedo = true
	terrain_material.roughness = 1.0

	mesh_instance.material_override = terrain_material

	add_child(mesh_instance)

	# Tao va cham
	var body := StaticBody3D.new()
	body.name = "IslandCollision"

	var collision := CollisionShape3D.new()
	collision.shape = island_mesh.create_trimesh_shape()

	body.add_child(collision)
	add_child(body)

	print(
		"Island collision created: ",
		collision.shape != null
	)


# ==========================================
# TINH DO CAO DIA HINH GOC
# ==========================================

func get_height(x: float, z: float) -> float:

	var distance: float = Vector2(x, z).length()

	# Hinh dang bo bien
	var edge_value: float = edge_noise.get_noise_2d(
		x * 0.003,
		z * 0.003
	)

	var island_radius: float = map_size * 0.42 * (
		1.0 + edge_value * 0.12
	)

	var normalized_distance: float = distance / island_radius

	# Do cao co ban
	var base_height: float = (
		1.0 - normalized_distance
	) * 38.0

	# Doi va dia hinh nho
	var hills: float = detail_noise.get_noise_2d(
		x * 0.006,
		z * 0.006
	) * 9.0

	# Tao nui
	var mountain_value: float = mountain_noise.get_noise_2d(
		x * 0.002,
		z * 0.002
	)

	var mountain_signal: float = maxf(
		0.0,
		mountain_value - 0.05
	)

	var mountain_height: float = pow(
		mountain_signal,
		1.5
	) * 95.0

	# Han che nui gan bo bien
	var mountain_factor: float = smooth_range(
		normalized_distance,
		0.22,
		0.48
	)

	mountain_factor *= 1.0 - smooth_range(
		normalized_distance,
		0.82,
		1.0
	)

	# Tong hop dia hinh
	var terrain_height: float = (
		base_height
		+ hills
		+ mountain_height * mountain_factor
	)

	return terrain_height


# ==========================================
# LAY DO CAO THUC TE TREN MESH
# ==========================================

func get_surface_height(x: float, z: float) -> float:

	var step: float = map_size / float(resolution - 1)
	var half_size: float = map_size / 2.0

	# Chuyen toa do thanh toa do luoi
	var grid_x: float = (x + half_size) / step
	var grid_z: float = (z + half_size) / step

	# Gioi han pham vi luoi
	grid_x = clampf(
		grid_x,
		0.0,
		float(resolution - 1)
	)

	grid_z = clampf(
		grid_z,
		0.0,
		float(resolution - 1)
	)

	var cell_x: int = mini(
		int(floor(grid_x)),
		resolution - 2
	)

	var cell_z: int = mini(
		int(floor(grid_z)),
		resolution - 2
	)

	var u: float = grid_x - float(cell_x)
	var v: float = grid_z - float(cell_z)

	var x0: float = float(cell_x) * step - half_size
	var z0: float = float(cell_z) * step - half_size

	var x1: float = x0 + step
	var z1: float = z0 + step

	# Bon dinh cua o luoi
	var a := Vector3(
		x0,
		get_height(x0, z0),
		z0
	)

	var b := Vector3(
		x1,
		get_height(x1, z0),
		z0
	)

	var c := Vector3(
		x0,
		get_height(x0, z1),
		z1
	)

	var d := Vector3(
		x1,
		get_height(x1, z1),
		z1
	)

	# Tam giac A-B-C
	if u + v <= 1.0:

		return (
			a.y * (1.0 - u - v)
			+ b.y * u
			+ c.y * v
		)

	# Tam giac B-D-C
	return (
		b.y * (1.0 - v)
		+ d.y * (u + v - 1.0)
		+ c.y * (1.0 - u)
	)


# ==========================================
# HAM NOI SUY MEM
# ==========================================

func smooth_range(
	value: float,
	edge0: float,
	edge1: float
) -> float:

	var t: float = clampf(
		(value - edge0) / (edge1 - edge0),
		0.0,
		1.0
	)

	return t * t * (3.0 - 2.0 * t)


# ==========================================
# MAU SAC DIA HINH
# ==========================================

func add_terrain_vertex(
	surface: SurfaceTool,
	vertex: Vector3
) -> void:

	var terrain_color: Color = get_terrain_color(
		vertex.x,
		vertex.z,
		vertex.y
	)

	surface.set_color(terrain_color)
	surface.add_vertex(vertex)


func get_terrain_color(
	x: float,
	z: float,
	height: float
) -> Color:

	var sand_color := Color(0.82, 0.72, 0.48)
	var rock_color := Color(0.38, 0.39, 0.37)

	var biome_color: Color = biome_generator.get_biome_color(
		x,
		z,
		height
	)

	# Chuyen tiep cat sang biome
	if height < 8.0:

		var sand_blend: float = clampf(
			(height - 1.0) / 7.0,
			0.0,
			1.0
		)

		return sand_color.lerp(
			biome_color,
			sand_blend
		)

	# Chuyen tiep biome sang da
	var rock_blend: float = smooth_range(
		height,
		48.0,
		75.0
	)

	return biome_color.lerp(
		rock_color,
		rock_blend
	)


# ==========================================
# TAO DAI DUONG
# ==========================================

func create_ocean() -> void:

	var ocean := MeshInstance3D.new()
	ocean.name = "Ocean"

	var ocean_mesh := PlaneMesh.new()
	ocean_mesh.size = Vector2(3000, 3000)

	ocean.mesh = ocean_mesh
	ocean.position.y = 0.0

	var water_material := StandardMaterial3D.new()

	water_material.albedo_color = Color(
		0.025,
		0.20,
		0.36
	)

	water_material.roughness = 0.18
	water_material.metallic = 0.0

	ocean.material_override = water_material

	add_child(ocean)

	print("Ocean created successfully!")
