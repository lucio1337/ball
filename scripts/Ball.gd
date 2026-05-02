extends RigidBody3D

const FORCE = 8.0
const MAX_SPEED = 10.0

func _physics_process(delta):
	var fx = InputManager.smooth_x
	var fy = InputManager.smooth_y
	
	apply_central_force(Vector3(fx, 0, fy) * FORCE)
	
	if linear_velocity.length() > MAX_SPEED:
		linear_velocity = linear_velocity.normalized() * MAX_SPEED
