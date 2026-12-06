extends Node
class_name EntityAIComponent

@export var vision_area:Area3D
@export var sight_raycast:RayCast3D
@export var aim_raycast:RayCast3D
@export var movement:EntityMovementComponent
@export var heading_rotate:Node3D
@export var weapon_holder:EntityWeaponHolder
@export var sec_before_shoot := 0.1	# time before start shooting when has clear shot
@export var chase_radius := 7.0		# distance to player above, will move towards player

@export var max_turn_speed := 3

var before_shoot_timer:Timer

var player:Player
var entity:Entity3D
var has_line_of_sight := false
var aimed_at_player := false
var player_last_seen := Vector3.ZERO
var seen_player := false
var can_shoot := false

func _ready() -> void:
	if owner is not Entity3D:
		printerr("Entity movement component not child of Entity3D")
		queue_free()
		return
	entity = owner
	vision_area.body_entered.connect(_on_body_entered)
	vision_area.body_exited.connect(_on_body_exited)

	before_shoot_timer = Timer.new()
	before_shoot_timer.wait_time = sec_before_shoot
	before_shoot_timer.one_shot = true
	before_shoot_timer.timeout.connect(start_shooting)
	add_child(before_shoot_timer)

	set_process(false)
	set_physics_process(false)

	_initialize()

# override for _ready stuff
func _initialize():
	pass

func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		player = body
		seen_player = false
		set_process(true)
		set_physics_process(true)

func _on_body_exited(body: Node3D) -> void:
	if body is Player:
		player = null
		set_process(false)
		set_physics_process(false)

func _physics_process(delta: float) -> void:
	if !player:
		set_process(false)
		set_physics_process(false)
		return

	var raycast_to_player := player.global_position - sight_raycast.global_position
	sight_raycast.target_position = raycast_to_player

	var sight_collider = sight_raycast.get_collider()
	if sight_collider is Player:
		has_line_of_sight = true
		seen_player = true
		player_last_seen = player.global_position
	else:
		has_line_of_sight = false

	var dist_to_player_sq := (player_last_seen - sight_raycast.global_position).length_squared()

	if dist_to_player_sq > chase_radius * chase_radius:
		chase_ai(delta)
	else:
		shoot_ai(delta)

	# if !aimed_at_player:
	# 	return

	# stuff

func shoot_ai(delta: float) -> void:
	movement.stop()
	var aim_collider := aim_raycast.get_collider()
	if aim_collider is Player:
		aimed_at_player = true
		if before_shoot_timer.is_stopped():
			before_shoot_timer.start()
	else:
		rotate_towards_player(delta)
		aimed_at_player = false
		before_shoot_timer.stop()
		stop_shooting()

func chase_ai(_delta: float) -> void:
	if !seen_player: return
	movement.set_target(player_last_seen)

func start_shooting() -> void:
	if can_shoot: return
	can_shoot = true

	weapon_holder.start_attacking()


func stop_shooting() -> void:
	if !can_shoot: return
	can_shoot = false

	weapon_holder.stop_attacking()

var rotate_deadzone := 0.01

func rotate_towards_player(delta: float):
	var to_player := player_last_seen - entity.global_position
	var targ_angle := atan2(-to_player.x, -to_player.z)
	var angle_err := angle_difference(heading_rotate.rotation.y, targ_angle)
	if abs(angle_err) < rotate_deadzone: return
	heading_rotate.rotation.y += clampf(angle_err * 10.0, -max_turn_speed, max_turn_speed) * delta
