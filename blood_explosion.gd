extends Node2D

var factor := .33333
var dmg = 25
var bunnal : Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	factor = clamp(factor + (delta * 144), .33333, 32)
	scale = Vector2(factor,factor)
	if scale.x == 32:
		for enemy in $Area2D.get_overlapping_bodies():
			if enemy.is_in_group("Enemy"):
				enemy.damage(dmg)
				bunnal.heal(7)
		queue_free()
