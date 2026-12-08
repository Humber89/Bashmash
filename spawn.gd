extends Node2D


# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func spawn(input_enemy : Node2D):
	var enemy = input_enemy.instantiate()
	get_parent().add_child.call_deferred(enemy)
	enemy.position = position
