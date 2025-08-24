extends RigidBody2D

var speed = 200.0

func _ready():
	var angle = randf() * TAU  # TAU = 2π
	var direction = Vector2(cos(angle), sin(angle))
	linear_velocity = direction * speed
	gravity_scale = 0.2  # 可调重力
