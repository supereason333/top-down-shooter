extends Area3D
class_name Interact3D

signal interacted(player:Player)

@export var component_name:String

func interact(player:Player) -> void:
	interacted.emit(player)
