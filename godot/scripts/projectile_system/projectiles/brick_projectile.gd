extends Projectile3D

@onready var body:RigidBody3D = $Body

func _ready() -> void:
	await get_tree().physics_frame

	body.apply_central_impulse(-self.global_basis.z * 10)
