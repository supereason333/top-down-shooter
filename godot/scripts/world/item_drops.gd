extends Node3D
class_name WorldItemDrops

const DEFAULT_PICKUP:PackedScene = preload("uid://bbtlv40mjnrgo")

func drop_item(item:ItemData, trans: Transform3D) -> void:
	var master := item.get_master()
	var pickup:ItemPickup
	if master.item_pickup_scene:
		pickup = master.item_pickup_scene.instantiate()
		pickup.item = item
	else:
		pickup = DEFAULT_PICKUP.instantiate()
		pickup.item = item
	pickup.transform = trans
	add_child(pickup)
