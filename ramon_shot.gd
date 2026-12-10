extends Node2D

@export var speed := 2000
@export var dmg := 20
var trajectory : Vector2
var time_alive : float = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if trajectory != null:
		time_alive += delta
		position += trajectory * speed * delta
		rotation = trajectory.angle() + PI/2
	for body in $Area.get_overlapping_bodies():
		if body.is_in_group("Player"):
			body.damage(dmg)
			queue_free()
			break
	if time_alive > 2:
		queue_free()
