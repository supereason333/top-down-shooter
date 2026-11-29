extends Node
class_name BasicHealth

signal health_changed(new:float)
signal death

@export var max_health := 100.0

var health := 0.0

func _ready() -> void:
	health = max_health

func update_health(value:float):
	health += value
	if health > max_health:
		health = max_health
	if health <= 0:
		health = 0
		death.emit()
	health_changed.emit(health)
