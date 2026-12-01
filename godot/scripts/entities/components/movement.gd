extends Node
class_name EntityMovementComponent

func _ready() -> void:
	if owner is not Entity3D:
		printerr("Entity movement component not child of Entity3D")
		queue_free()
		return

	_initialize()

# override for _ready stuff
func _initialize():
	pass
