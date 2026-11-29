extends Node3D

@onready var item_equip:Node3D = $ItemEquip

func _raycast_collision_changed(pos: Vector3) -> void:
	rotation.y = -Vector2(
		global_position.x,
		global_position.z
	).angle_to_point(Vector2(
		pos.x,
		pos.z
	)) - PI/2

	item_equip.look_at(pos)
