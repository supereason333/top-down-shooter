extends Node3D
class_name World

@onready var projectile_mngr:ProjectilesMngr = $ProjectilesMngr
@onready var item_drops:WorldItemDrops = $ItemDrops

func _ready() -> void:
	Global.world = self
	Global.projectile_mngr = projectile_mngr
	Global.item_drops = item_drops
