extends Node3D
class_name ItemEquip

signal item_consumed
signal remove_blocked
signal remove_unblocked

var item:ItemData
var instance:Item3D

func force_equip(new:ItemData):
	force_unequip()
	if !new: return

	item = new
	instance = Global.item_lib.get_new_instance(new.id)
	await get_tree().process_frame
	if instance:
		instance._load_from_data(item)
		instance.item_owner = owner
		add_child(instance)

		instance.remove_blocked.connect(remove_blocked.emit)
		instance.remove_unblocked.connect(remove_unblocked.emit)
		instance.consumed.connect(_on_consumed)

func equip_item(new:ItemData) -> bool:
	if !unequip(): return false
	if !new: return true

	item = new
	instance = Global.item_lib.get_new_instance(new.id)
	if instance:
		instance._load_from_data(item)
		instance.item_owner = owner
		add_child(instance)

		instance.remove_blocked.connect(remove_blocked.emit)
		instance.remove_unblocked.connect(remove_unblocked.emit)
		instance.consumed.connect(_on_consumed)

	return true

func force_unequip():
	if !item: return

	if instance:
		instance._unload_into_data(item)
		instance.queue_free()
	item = null
	instance = null

func unequip() -> bool:
	if !instance: return true
	if !can_unequip(): return false

	if instance:
		instance._unload_into_data(item)
		instance.queue_free()
	item = null
	instance = null

	return true

func can_unequip() -> bool:
	if !instance: return true
	return instance.can_unequip()

func _unhandled_input(event: InputEvent) -> void:
	if instance:
		instance._item_input(event)

func _on_consumed():
	instance = null
	item = null
	item_consumed.emit()
	remove_unblocked.emit()
