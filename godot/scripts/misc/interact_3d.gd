extends Area3D
class_name Interact3D

signal interacted(player:Player)
signal interacted_action(player:Player, action_id:StringName)

@export var component_name:String
@export var actions:Array[InteractAction]

func _ready() -> void:
	if actions.is_empty():
		actions.append(Global.default_interact_action)

func interact(player:Player) -> void:
	interacted.emit(player)

func interact_input(player:Player, input:InputEvent) -> void:
	for action in actions:
		if input.is_action_pressed(action.action):
			interacted.emit(player)
			interacted_action.emit(player, action.action)
