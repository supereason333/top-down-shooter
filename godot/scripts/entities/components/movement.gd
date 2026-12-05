extends Node
class_name EntityMovementComponent

@export var walk_speed := 10.0
@export var response := 10.0
@export var max_force := 600.0
@export var close_enough := 1.0

var entity:Entity3D

var target:Vector2
var moving := false

func _ready() -> void:
	if owner is not Entity3D:
		printerr("Entity movement component not child of Entity3D")
		queue_free()
		return

	entity = owner

	_initialize()

# override for _ready stuff
func _initialize():
	pass

func _physics_process(delta: float) -> void:
	if !moving:
		set_process(false)
		set_physics_process(false)
		return

	var pos := Global.vec3t2(entity.global_position)
	var dist_to_sq := (target - pos).length_squared()
	if dist_to_sq <= close_enough * close_enough:
		stop()
		return

	var err := target - pos
	var target_velocity := err.normalized() * walk_speed
	var velocity_err := target_velocity - Global.vec3t2(entity.linear_velocity)

	entity.apply_central_force((Global.vec2t3(velocity_err) * response * entity.mass).limit_length(max_force))


func set_target(pos:Vector3) -> void:
	moving = true
	set_process(true)
	set_physics_process(true)
	target = Global.vec3t2(pos)

func stop() -> void:
	if !moving: return
	moving = false
	set_process(false)
	set_physics_process(false)
