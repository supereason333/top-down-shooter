extends RigidBody3D
class_name ItemPickup

@export var preloaded_item:StringName

var item:ItemData

func _ready() -> void:
	if !preloaded_item:
		if !item: queue_free()
		return
	item = Global.item_lib.get_new(preloaded_item)
	if !item:
		queue_free()
		return
	var master :=  item.get_master()
	if master.item_pickup_scene:
		var new:ItemPickup = master.item_pickup_scene.instantiate()
		new.item = item
		new.transform = transform
		get_parent().add_child.call_deferred(new)
		queue_free()


func take() -> ItemData:
	queue_free()
	return item
