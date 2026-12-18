
extends Node3D

@export var world_seed: int = 12345
@export var map_size: float = 1024.0
@export var resolution: int = 129

var noise := FastNoiseLite.new()


func _ready() -> void:
	generate_island()
	create_ocean()


# ==========================================
# TAO DIA HINH DAO
# ==========================================

func generate_island() -> void:
	noise.seed = world_seed
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	noise.frequency = 1.0

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	var step := map_size / float(resolution - 1)
	var half_size := map_size / 2.0

	for z in range(resolution - 1):
		for x in range(resolution - 1):
			var x0 := x * step - half_size
			var z0 := z * step - half_size
			var x1 := x0 + step
			var z1 := z0 + step

			var a := Vector3(x0, get_height(x0, z0), z0)
			var b := Vector3(x1, get_height(x1, z0), z0)
			var c := Vector3(x0, get_height(x0, z1), z1)
			var d := Vector3(x1, get_height(x1, z1), z1)

			# Giu nguyen thu tu dinh tam giac da sua
			add_terrain_vertex(surface, a)
			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, c)

			add_terrain_vertex(surface, b)
			add_terrain_vertex(surface, d)
			add_terrain_vertex(surface, c)

	# Tao normals va mesh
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

	print("Island collision created: ", collision.shape != null)


# ==========================================
# THEM DINH VA MAU SAC DIA HINH
# ==========================================

func add_terrain_vertex(surface: SurfaceTool, vertex: Vector3) -> void:
	surface.set_color(get_terrain_color(vertex.y))
	surface.add_vertex(vertex)


func get_terrain_color(height: float) -> Color:
	var sand_color: Color = Color(0.82, 0.72, 0.48)
	var grass_color: Color = Color(0.25, 0.55, 0.22)

	var blend: float = clampf(height / 6.0, 0.0, 1.0)

	return sand_color.lerp(grass_color, blend)


# ==========================================
# TINH DO CAO DIA HINH
# ==========================================

func get_height(x: float, z: float) -> float:
	var distance := Vector2(x, z).length()

	var edge_noise := noise.get_noise_2d(
		x * 0.003,
		z * 0.003
	)

	var island_radius := map_size * 0.42 * (1.0 + edge_noise * 0.12)
	var normalized_distance := distance / island_radius

	var base_height := (1.0 - normalized_distance) * 38.0

	var terrain_noise := noise.get_noise_2d(
		x * 0.012,
		z * 0.012
	) * 4.0

	return base_height + terrain_noise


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
	water_material.albedo_color = Color(0.025, 0.20, 0.36)
	water_material.roughness = 0.18
	water_material.metallic = 0.0

	ocean.material_override = water_material

	add_child(ocean)

	print("Ocean created successfully!")
