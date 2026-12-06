# does stuff like hide and show ceilling when player enters
extends Node3D

@export var ceilling:Node3D
@export var room_area:Area3D

var player_inside := false

func _ready() -> void:
	ceilling.show()
	room_area.body_entered.connect(_on_body_entered)
	room_area.body_exited.connect(_on_body_exited)

func _on_body_entered(body:Node3D) -> void:
	if body is Player:
		player_inside = true
		ceilling.hide()

func _on_body_exited(body:Node3D) -> void:
	if body is Player:
		player_inside = false
		ceilling.show()
