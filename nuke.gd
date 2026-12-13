extends Node2D

var mouse_on := false
var time := 5.0
var explosion = preload("res://fireball_explosion.tscn")

func _process(delta: float) -> void:
	if visible:
		time -= delta
	$Label.text = str(int(ceil(time)))
	if time <= 0:
		time = 5
		var explode = explosion.instantiate()
		explode.dmg = 25
		$"../SubViewportContainer/SubViewport".add_child(explode)
		explode.global_position = Vector2(($reticle.position.x + 77)  * 7.7805, ($reticle.position.y + 26) * 12.4615)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and mouse_on:
		while Input.is_action_pressed("click"):
			var horiz = clamp(get_local_mouse_position().y, -26, 26)
			var vert = clamp(get_local_mouse_position().x, -77, 77)
			$barH.position.y = horiz
			$barV.position.x = vert
			$reticle.position = Vector2(vert, horiz)
			await get_tree().process_frame


func _on_area_2d_mouse_entered() -> void:
	mouse_on = true


func _on_area_2d_mouse_exited() -> void:
	mouse_on = false
