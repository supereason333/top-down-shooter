extends VBoxContainer

@onready var inventory:PlayerInventory = %Inventory
@onready var drop_point:Node3D = %ItemDropPoint

func _ready() -> void:
	for item in Global.item_lib.lookup.keys():
		var btn := Button.new()
		btn.text = item
		btn.pressed.connect(add_item.bind(item))
		add_child(btn)


func add_item(item:StringName) -> void:
	var new := Global.item_lib.get_new(item)
	if !inventory.add_item(new):
		Global.item_drops.drop_item(new, drop_point.global_transform)
