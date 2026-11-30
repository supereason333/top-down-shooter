extends MeshInstance3D

@onready var spawn_pos:Node3D = $Node3D

func _on_interact_3d_interacted(_player: Player) -> void:
	Global.item_drops.drop_item(Global.item_lib.get_new("brick"), spawn_pos.global_transform)
