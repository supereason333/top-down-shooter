extends CanvasLayer
class_name UiMngr

@onready var hud:Control = $HUD
@onready var inventory:Control = %InventoryUIRoot
@onready var override_ui:Control = $OverrideUI

var inventory_id:int

@export var controls:Array[Control]
var active:int
var default:int

func _ready() -> void:
	for c in controls.size():
		if controls[c] == hud:
			default = c
			controls[c].show()
			continue
		elif controls[c] == inventory:
			inventory_id = c
		controls[c].hide()
	set_default()

func set_active_id(id:int) -> void:
	if id < 0 or id >= controls.size(): return
	controls[active].hide()
	controls[id].show()
	active = id

func set_active_control(node:Control) -> void:
	for i in controls.size():
		if controls[i] == node:
			controls[active].hide()
			controls[i].show()
			active = i
			return

func set_default() -> void:
	if active == default: return
	controls[active].hide()
	controls[default].show()
	active = default

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		if active == inventory_id:
			set_active_id(default)
		else:
			set_active_id(inventory_id)
