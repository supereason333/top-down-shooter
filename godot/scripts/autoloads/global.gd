extends Node

@export var default_interact_action:InteractAction

@export var item_lib:ItemLibrary
@export var projectile_lib:ProjectileLibrary

var world:World
var projectile_mngr:ProjectilesMngr
var item_drops:WorldItemDrops

func _ready() -> void:
	item_lib.initialize()
	projectile_lib.initialize()

# projects onto XZ plane
func vec3t2(vec3: Vector3) -> Vector2:
	return Vector2 (
		vec3.x, vec3.z
	)

func vec2t3(vec2: Vector2) -> Vector3:
	return Vector3 (
		vec2.x,
		0.0,
		vec2.y
	)
