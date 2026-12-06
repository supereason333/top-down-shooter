extends Node
class_name RoomController

var parent:CSGBox3D
var ceiling:MeshInstance3D

var player_inside := false

func _ready() -> void:
	parent = get_parent()
	var area := Area3D.new()
	area.collision_layer = 0
	area.collision_mask = 1 << 1
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)
	parent.add_child.call_deferred(area)

	var collision := CollisionShape3D.new()
	area.add_child(collision)
	var shape := BoxShape3D.new()
	shape.size = parent.size
	collision.shape = shape

	ceiling = MeshInstance3D.new()
	ceiling.name = "Ceiling"
	ceiling.rotation.x = -PI/2
	ceiling.position.y = parent.size.y / 2
	var mesh := QuadMesh.new()
	mesh.size = Vector2(Global.vec3t2(parent.size))
	ceiling.mesh = mesh
	parent.add_child.call_deferred(ceiling)

func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		player_inside = true
		ceiling.hide()

func _on_body_exited(body: Node3D) -> void:
	if body is Player:
		player_inside = false
		ceiling.show()
