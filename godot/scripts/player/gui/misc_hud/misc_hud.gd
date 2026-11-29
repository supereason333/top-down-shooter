extends Control
class_name MiscHUD

@onready var mouse_follow:Control = $MouseFollow
@onready var name_label:Label = $MouseFollow/PanelContainer/MarginContainer/VBox/NameLabel
@onready var mass_label:Label = $MouseFollow/PanelContainer/MarginContainer/VBox/MassLabel

var hovered:Object

func _process(_delta: float) -> void:
	if !hovered:
		mouse_follow.visible = false
		return

	if hovered is ItemPickup:
		mouse_follow.visible = true
		mouse_follow.position = get_local_mouse_position()
		name_label.text = hovered.item.display_name
		mass_label.text = "%s Kg" % (hovered.item.net_mass if hovered.item is ContainerItem else hovered.item.mass)
	else:
		mouse_follow.visible = false
