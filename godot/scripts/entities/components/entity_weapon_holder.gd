extends Node3D
class_name EntityWeaponHolder

@onready var shoot_timer:Timer = $ShootTimer

@export var preload_weapon:StringName
@export var shoot_interval:float = 0.5
@export var spread_angle:float = 0.1	# one standard deviation of spread

var item_data:ItemData
var item_instance:Item3D

var attacking := false

func _ready() -> void:
	shoot_timer.wait_time = shoot_interval

	item_data = Global.item_lib.get_new(preload_weapon)
	item_instance = Global.item_lib.get_new_instance(preload_weapon)
	item_instance._load_from_data(item_data)

	item_instance.item_owner = owner

	add_child(item_instance)

func start_attacking() -> void:
	attacking = true
	if shoot_timer.is_stopped():
		shoot_timer.start()
		shoot()

func stop_attacking() -> void:
	attacking = false

func _shoot_timeout() -> void:
	if !attacking:
		shoot_timer.stop()
		return
	shoot()

func shoot() -> void:
	var axis := Vector3.UP.rotated(Vector3.FORWARD, randf_range(0, PI))
	var offset_angle := randfn(0, spread_angle)
	self.basis = Basis.IDENTITY.rotated(axis, offset_angle)

	var event := InputEventMouseButton.new()
	event.pressed = true
	event.button_index = MOUSE_BUTTON_LEFT
	item_instance._item_input(event)
