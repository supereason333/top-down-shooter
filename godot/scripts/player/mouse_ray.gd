extends RayCast3D

signal raycast_collision_updated(pos:Vector3)

@onready var inventory:PlayerInventory = %Inventory
@onready var mouse_marker:Node3D = $"../MouseMarker"
@onready var misc_hud:MiscHUD = %MiscHUD

func _physics_process(_delta: float) -> void:
	var collider := get_collider()

	_mouse_marker(collider)
	_item_pickup(collider)

func _mouse_marker(collider: Object):
	if collider:
		mouse_marker.visible = true
		var collision_pos := get_collision_point()
		raycast_collision_updated.emit(collision_pos)
		mouse_marker.global_position = collision_pos
	else:
		mouse_marker.visible = false

func _item_pickup(collider: Object) -> void:
	misc_hud.hovered = collider
	if collider is ItemPickup:
		if Input.is_action_just_pressed("interact"):
			if inventory.add_item(collider.item):
				collider.take()
