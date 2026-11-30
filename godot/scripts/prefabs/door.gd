extends Node3D

@export var open_forwards := true

@onready var hinge:Node3D = $Hinge
@onready var body:AnimatableBody3D = $Hinge/Body
@onready var body_target:Node3D = $Hinge/BodyPos

var open := false
var opening := false

func _ready() -> void:
	set_physics_process(false)

func _on_interact_3d_interacted(_player: Player) -> void:
	if opening: return
	opening = true
	set_physics_process(true)
	if open:
		open = false
		var tween := create_tween()
		tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		tween.tween_property(hinge, "rotation:y", 0, 0.2).finished.connect(_finished)
	else:
		open = true
		var angle = 2 if open_forwards else -2
		var tween := create_tween()
		tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		tween.tween_property(hinge, "rotation:y", angle, 0.2).finished.connect(_finished)

func _physics_process(_delta: float) -> void:
	body.global_transform = body_target.global_transform

func _finished() -> void:
	opening = false
	set_physics_process(false)
