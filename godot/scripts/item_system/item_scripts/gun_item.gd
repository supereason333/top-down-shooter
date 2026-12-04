extends Item3D

@onready var collision_detection:Area3D = $CollisionDetection
@onready var bullet_origin:Marker3D = $BulletOrigin

var _can_unequip := true

# func _ready() -> void:
# 	remove_blocked.emit()
# 	await get_tree().create_timer(2).timeout
# 	_can_unequip = true
# 	remove_unblocked.emit()

func can_unequip() -> bool:
	return _can_unequip

func _item_input(event:InputEvent):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if !collision_detection.get_overlapping_bodies().is_empty():
				# print(collision_detection.get_overlapping_bodies())
				return	# gun inside wall, cant fire
			var friendly := true if item_owner is Player else false
			Global.projectile_mngr.register_new_default("bullet_ray", bullet_origin.global_transform, friendly)
