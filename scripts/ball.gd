extends RigidBody2D

# Simulate gravity to the right
const GRAVITY_FORCE = 400.0  # Adjust as needed

func _physics_process(delta):
	# Apply force to the right every frame (like horizontal gravity)
	apply_central_force(Vector2(GRAVITY_FORCE, 0))
