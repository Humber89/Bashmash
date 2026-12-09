extends Node2D


# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func spawn(input_enemy : PackedScene):
	var enemy = input_enemy.instantiate()
	get_parent().add_child.call_deferred(enemy)
	enemy.position = Vector2(position.x + randf_range(-30,30), position.y + randf_range(-30,30))
