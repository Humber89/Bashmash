extends Node2D

var factor := .33333
var dmg = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(str(position))
	factor = clamp(factor + (delta * 144), .33333, 18)
	scale = Vector2(factor,factor)
	if scale.x == 18:
		for enemy in $Area2D.get_overlapping_bodies():
			if enemy.is_in_group("Enemy"):
				enemy.damage(dmg)
		queue_free()
