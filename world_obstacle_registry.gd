
extends Node

# ==========================================
# WORLD OBSTACLE REGISTRY
# ==========================================

var obstacles: Array[Dictionary] = []


# ==========================================
# DANG KY VAT CAN
# ==========================================

func register_obstacle(
	position: Vector3,
	radius: float,
	obstacle_type: String
) -> void:

	obstacles.append({
		"position": Vector2(position.x, position.z),
		"radius": radius,
		"type": obstacle_type
	})


# ==========================================
# KIEM TRA KHU VUC BI CHAN
# ==========================================

func is_area_blocked(
	position: Vector3,
	check_radius: float
) -> bool:

	var check_position := Vector2(
		position.x,
		position.z
	)

	for obstacle in obstacles:

		var obstacle_position: Vector2 = obstacle["position"]
		var obstacle_radius: float = obstacle["radius"]
		var obstacle_type: String = obstacle["type"]

		var distance: float = check_position.distance_to(
			obstacle_position
		)

		# San go: chi chan neu trung o luoi
		# Cho phep dat san canh nhau
		if obstacle_type == "floor":

			if distance < check_radius:
				return true

		# Cay, da va vat can khac
		else:

			if distance < check_radius + obstacle_radius:
				return true

	return false


# ==========================================
# XOA DU LIEU
# ==========================================

func clear_obstacles() -> void:

	obstacles.clear()


# ==========================================
# DEM VAT CAN
# ==========================================

func get_obstacle_count() -> int:

	return obstacles.size()
