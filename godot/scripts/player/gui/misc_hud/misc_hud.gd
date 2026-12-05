extends Control
class_name MiscHUD

@onready var tabs:TabContainer = %MouseDispTabs
@onready var item_hover:Control = $ItemHover

@onready var pickup_name_label:Label = $ItemHover/PanelContainer/MarginContainer/MouseDispTabs/ItemDisplay/NameLabel
@onready var pickup_mass_label:Label = $ItemHover/PanelContainer/MarginContainer/MouseDispTabs/ItemDisplay/MassLabel

@onready var interact_label:Label = $ItemHover/PanelContainer/MarginContainer/MouseDispTabs/InteractDisplay

var hovered:Object
var can_pickup := true:
	set(value):
		if value == can_pickup: return
		can_pickup = value
		if can_pickup:
			item_hover.modulate.a = 1
		else:
			item_hover.modulate.a = 0.5

func _process(_delta: float) -> void:
	if !hovered:
		item_hover.visible = false
		return

	item_hover.visible = true
	item_hover.position = get_local_mouse_position()

	if hovered is ItemPickup:
		tabs.current_tab = 0

		pickup_name_label.text = hovered.item.display_name
		pickup_mass_label.text = "%s Kg" % (hovered.item.net_mass if hovered.item is ContainerItem else hovered.item.mass)
	elif hovered is Interact3D:
		tabs.current_tab = 1

		interact_label.text = hovered.component_name
	else:
		item_hover.visible = false
