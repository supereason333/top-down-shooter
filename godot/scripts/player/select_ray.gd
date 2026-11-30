extends RayCast3D

@onready var inventory:PlayerInventory = %Inventory
@onready var misc_hud:MiscHUD = %MiscHUD

func _physics_process(_delta: float) -> void:
	var collider := get_collider()

	misc_hud.hovered = collider
	if collider is ItemPickup:
		if Input.is_action_just_pressed("interact"):
			if inventory.add_item(collider.item):
				collider.take()
	elif collider is Interact3D:
		if Input.is_action_just_pressed("interact"):
			collider.interact(owner)
