extends Node2D

@export var speed := 1000
@export var dmg := 20
var trajectory : Vector2
var time_alive : float = 0
var explosion = preload("res://fireball_explosion.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("created")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if trajectory != null:
		time_alive += delta
		position += trajectory * speed * delta
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Enemy"):
			body.damage(dmg)
			var explode = explosion.instantiate()
			explode.dmg = dmg
			add_sibling(explode)
			explode.position = position
			queue_free()
			break
	if time_alive > 2:
		var explode = explosion.instantiate()
		explode.dmg = int(dmg / 2.0)
		add_sibling(explode)
		explode.position = position
		queue_free()
