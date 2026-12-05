extends RayCast3D

@onready var inventory:PlayerInventory = %Inventory
@onready var misc_hud:MiscHUD = %MiscHUD

var overlay_range := 3.0
var interact_range := 1.5

var player:Player

func _ready() -> void:
	player = owner

func _physics_process(_delta: float) -> void:
	var collider := get_collider()
	if collider is not Node3D:
		misc_hud.hovered = null
		return
	var dist := player.global_position.distance_squared_to(collider.global_position)

	if dist <= interact_range * interact_range:
		misc_hud.hovered = collider
		misc_hud.can_pickup = true
		if collider is ItemPickup:
			if Input.is_action_just_pressed("interact"):
				if inventory.add_item(collider.item):
					collider.take()
		elif collider is Interact3D:
			if Input.is_action_just_pressed("interact"):
				collider.interact(owner)
	elif dist <= overlay_range * overlay_range:
		misc_hud.hovered = collider
		misc_hud.can_pickup = false
	else:
		misc_hud.hovered = null
