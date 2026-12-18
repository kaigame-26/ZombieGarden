
extends Node

enum Biome {
	GRASSLAND,
	FOREST,
	MOUNTAIN,
	SWAMP
}

var biome_seed: int = 12345

var temperature_noise := FastNoiseLite.new()
var moisture_noise := FastNoiseLite.new()


# ==========================================
# KHOI TAO
# ==========================================

func setup(seed_value: int) -> void:
	biome_seed = seed_value

	temperature_noise.seed = biome_seed + 3000
	temperature_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	temperature_noise.frequency = 0.0025
	temperature_noise.fractal_octaves = 3
	temperature_noise.fractal_gain = 0.5

	moisture_noise.seed = biome_seed + 4000
	moisture_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	moisture_noise.frequency = 0.003
	moisture_noise.fractal_octaves = 3
	moisture_noise.fractal_gain = 0.5


# ==========================================
# NHIET DO VA DO AM
# ==========================================

func get_temperature(x: float, z: float, height: float) -> float:
	var temperature: float = temperature_noise.get_noise_2d(x, z)

	temperature -= maxf(0.0, height - 40.0) * 0.008

	return temperature


func get_moisture(x: float, z: float) -> float:
	return moisture_noise.get_noise_2d(x, z)


# ==========================================
# PHAN LOAI BIOME CHINH
# ==========================================

func get_biome(x: float, z: float, height: float) -> int:
	var temperature: float = get_temperature(x, z, height)
	var moisture: float = get_moisture(x, z)

	if height > 65.0:
		return Biome.MOUNTAIN

	if moisture > 0.30 and height < 18.0:
		return Biome.SWAMP

	var forest_signal: float = moisture - temperature * 0.15

	if forest_signal > -0.05:
		return Biome.FOREST

	return Biome.GRASSLAND


# ==========================================
# PHOI MAU BIOME MEM
# ==========================================

func get_biome_color(x: float, z: float, height: float) -> Color:
	var temperature: float = get_temperature(x, z, height)
	var moisture: float = get_moisture(x, z)

	# Mau co ban cua tung biome
	var grass_color := Color(0.38, 0.68, 0.24)
	var forest_color := Color(0.075, 0.30, 0.105)
	var mountain_color := Color(0.43, 0.44, 0.43)
	var swamp_color := Color(0.25, 0.34, 0.12)

	# --------------------------------------
	# 1. GRASSLAND VA FOREST
	# --------------------------------------

	var forest_signal: float = moisture - temperature * 0.15

	var forest_weight: float = smooth_range(
		forest_signal,
		-0.20,
		0.12
	)

	var result: Color = grass_color.lerp(
		forest_color,
		forest_weight
	)

	# --------------------------------------
	# 2. SWAMP
	# --------------------------------------

	var swamp_weight: float = smooth_range(
		moisture,
		0.20,
		0.60
	)

	# Dam lay chu yeu xuat hien o vung thap
	var lowland_weight: float = 1.0 - smooth_range(
		height,
		8.0,
		24.0
	)

	swamp_weight *= lowland_weight

	result = result.lerp(
		swamp_color,
		swamp_weight
	)

	# --------------------------------------
	# 3. MOUNTAIN
	# --------------------------------------

	var mountain_weight: float = smooth_range(
		height,
		42.0,
		70.0
	)

	result = result.lerp(
		mountain_color,
		mountain_weight
	)

	return result


# ==========================================
# NOI SUY SMOOTH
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
