extends RigidBody2D

var SPEED = 700.0
var JUMP_FORCE = -1600.0
@export_range(1, 2, 1) var player_idx: int = 1

var jump_queued = false
var input_dir = 0.0
@onready var ground_ray: RayCast2D = $GroundRay

func _ready() -> void:
	lock_rotation = true

func _physics_process(_delta: float) -> void:
	# Only handle INPUT here
	if player_idx == 1:
		input_dir = Input.get_axis("a", "d")
		if Input.is_action_just_pressed("w") and ground_ray.is_colliding():
			jump_queued = true
	elif player_idx == 2:
		input_dir = Input.get_axis("left", "right")
		if Input.is_action_just_pressed("up") and ground_ray.is_colliding():
			jump_queued = true

# This is the "safe zone" for overriding RigidBody physics
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	# 1. Handle Jumping
	if jump_queued:
		# Use state.apply_central_impulse instead of the node's method
		state.apply_central_impulse(Vector2(0, JUMP_FORCE))
		jump_queued = false
	
	# 2. Handle Snappy Movement
	# We get the current velocity from the 'state'
	var v = state.linear_velocity
	v.x = input_dir * SPEED
	
	# Apply it back to the state
	state.linear_velocity = v
