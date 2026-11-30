extends VBoxContainer

@export var panels:Array[Panel]

var last_equipped := 0

func _ready() -> void:
	for panel in panels:
		panel.modulate.a = 0.5

func _queued_equip(_slot: int) -> void:
	pass # Replace with function body.

func _item_removed(slot: int) -> void:
	panels[slot].get_child(0).texture = null

func _item_added(slot: int, item: ItemData) -> void:
	var panel := panels[slot]
	var master := item.get_master()
	panel.get_child(0).texture = master.inventory_icon

func _equipped_changed(slot: int) -> void:
	var last := panels[last_equipped]
	last.modulate.a = 0.5
	last_equipped = slot
	var current := panels[slot]
	current.modulate.a = 1
