extends Projectile3D

@export_flags_3d_physics var collision_mask:int

var shot := false

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	if shot:
		set_physics_process(false)
		return

	shot = true

	var space_state = get_world_3d().direct_space_state
	var end := global_position - global_basis.z * 20
	var query := PhysicsRayQueryParameters3D.create(global_position, end)
	var result = space_state.intersect_ray(query)
	var mesh:MeshInstance3D = MeshInstance3D.new()
	if result.is_empty():
		mesh.position = -Vector3(0, 0, 10)
		var box_mesh := BoxMesh.new()
		box_mesh.size = Vector3(0.02, 0.02, 20)
		mesh.mesh = box_mesh
		add_child(mesh)

		get_tree().create_timer(0.2).timeout.connect(mesh.queue_free)
		return

	var collider:Object = result[&"collider"]
	if friendly:
		if collider is Entity3D:
			if collider.health:
				collider.health.update_health(-base_damage)
	else:
		if collider is Player:
			collider.health_component.update_health(-base_damage)

	var hit_position:Vector3 = result[&"position"]

	var length := global_position.distance_to(hit_position)
	mesh.position = -Vector3(0, 0, length / 2)
	var box := BoxMesh.new()
	box.size = Vector3(0.02, 0.02, length)
	mesh.mesh = box
	add_child(mesh)
	get_tree().create_timer(0.2).timeout.connect(mesh.queue_free)

	# do stuff like collide with entities
