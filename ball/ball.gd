extends RigidBody2D
#
#
#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0
#@export var bounce_strength: float = 1000
@onready var ground_ray: RayCast2D = $GroundRay
@onready var player_1: RigidBody2D = $"../Player1"

func _physics_process(delta: float) -> void:
	if ground_ray.is_colliding():
		var body = ground_ray.get_collider()
		if body.name == "Ground":
			get_tree().reload_current_scene()
		#self.apply_central_impulse(Vector2(0, -2000))
		
##func _physics_process(delta: float) -> void:
	##var max_speed = 800.0
	##if linear_velocity.length() > max_speed:
	   ##linear_velocity = linear_velocity.normalized() * max_speed
#
#var touching := false
#func _on_body_entered(body: Node) -> void:
	#if body and not touching:
		#touching = true
		#var throw_dir = (self.global_position - body.global_position).normalized()
		#throw_dir.x = clamp(throw_dir.x, -200, 200)
		#throw_dir.y = clamp(throw_dir.y, 0, 200)
		#self.apply_central_impulse(Vector2(throw_dir.x, abs(throw_dir.y)) * bounce_strength)
		#
#func _on_body_exited(body: Node) -> void:
	#if body and touching:
		#touching = false
