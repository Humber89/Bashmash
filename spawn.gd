extends Node2D

var enemies : Array[Resource] = [preload("uid://mipgv6diqg1a")]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	while true:
		var enemy = enemies[0].instantiate()
		get_parent().add_child.call_deferred(enemy)
		enemy.position = position
		await get_tree().create_timer(15).timeout


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
