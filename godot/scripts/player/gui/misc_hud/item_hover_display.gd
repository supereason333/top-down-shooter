extends Control
class_name ItemHoverDisplay

@onready var name_label:Label = %NameLabel
@onready var mass_label:Label = %MassLabel
@onready var interactions_box:VBoxContainer = %InteractOptionsBox

var displayed: Node3D
var parent: Control

var enabled := true:
	set(value):
		if value == enabled: return
		enabled = value
		if enabled:
			modulate.a = 1
		else:
			modulate.a = 0.5

func _ready() -> void:
	parent = get_parent()

func set_displayed(new: Node3D) -> void:
	displayed = new
	if displayed:
		set_process(true)
		show()
		if displayed is Interact3D:
			mass_label.hide()
			interactions_box.show()
			name_label.text = displayed.component_name
			for child in interactions_box.get_children(): child.queue_free()
			for action:InteractAction in displayed.actions:
				var label := Label.new()
				label.text = action.display_name + " - " + action.action
				interactions_box.add_child(label)
		elif displayed is ItemPickup:
			mass_label.show()
			interactions_box.hide()
			name_label.text = displayed.item.display_name
			mass_label.text = "%s Kg" % (displayed.item.net_mass if displayed.item is ContainerItem else displayed.item.mass)
		else:
			mass_label.hide()
			interactions_box.hide()
			name_label.name = displayed.name
	else:
		set_process(false)
		hide()

func _process(_delta: float) -> void:
	if !displayed:
		set_process(false)
		return
	position = parent.get_local_mouse_position()
