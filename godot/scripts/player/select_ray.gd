extends RayCast3D

@onready var inventory:PlayerInventory = %Inventory
@onready var misc_hud:MiscHUD = %MiscHUD

var overlay_range := 3.0
var interact_range := 1.5

var player:Player

var selected:Node3D
var can_interact := false

func _ready() -> void:
	player = owner

func _physics_process(_delta: float) -> void:
	var collider := get_collider()

	var dist := 0.0
	if collider is Node3D:
		dist = player.global_position.distance_squared_to(collider.global_position)
		if dist > overlay_range: collider = null

	if collider != selected:
		selected = collider
		misc_hud.item_hover.set_displayed(collider)

	if !selected: return

	if dist < interact_range:
		misc_hud.item_hover.enabled = true
		can_interact = true
	else:
		misc_hud.item_hover.enabled = false
		can_interact = false

func _unhandled_input(event: InputEvent) -> void:
	if !is_instance_valid(selected): return
	if !can_interact: return
	if selected is Interact3D:
		selected.interact_input(player, event)
	elif selected is ItemPickup:
		if event.is_action_pressed("interact"):
			if inventory.add_item(selected.item): selected.take()
			misc_hud.item_hover.set_displayed(null)
