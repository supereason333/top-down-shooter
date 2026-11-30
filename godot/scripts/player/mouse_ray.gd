extends RayCast3D

signal raycast_collision_updated(pos:Vector3)

@onready var mouse_marker:Node3D = $"../MouseMarker"

func _physics_process(_delta: float) -> void:
	var collider := get_collider()

	_mouse_marker(collider)

func _mouse_marker(collider: Object):
	if collider:
		mouse_marker.visible = true
		var collision_pos := get_collision_point()
		raycast_collision_updated.emit(collision_pos)
		mouse_marker.global_position = collision_pos
	else:
		mouse_marker.visible = false
