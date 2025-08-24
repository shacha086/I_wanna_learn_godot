extends Area2D

@onready var screen_rect := Rect2(Vector2.ZERO, get_viewport().get_visible_rect().size)

var speed: float = 500
var facing := Vector2.ZERO
var active := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	set_physics_process(false)
	connect("body_entered", Callable(self, "_on_body_entered"))


func deactive():
	active = false
	hide()
	set_physics_process(false)


func shoot(pos: Vector2, fac: Vector2):
	if active:
		return
	global_position = pos
	facing = fac
	active = true
	show()
	set_physics_process(true)
	
	
func _on_body_entered(body):
	if body is not TileMapLayer:
		return
	if not active:
		return
	deactive()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	if not active:
		return
	if not screen_rect.has_point(global_position):
		deactive()
	global_position += facing * speed * delta
