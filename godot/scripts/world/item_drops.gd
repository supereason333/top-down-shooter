extends Node3D
class_name WorldItemDrops

const PICKUP:PackedScene = preload("uid://bbtlv40mjnrgo")

func drop_item(item:ItemData, trans: Transform3D) -> void:
	var pickup:ItemPickup = PICKUP.instantiate()
	pickup.item = item
	pickup.transform = trans
	add_child(pickup)
