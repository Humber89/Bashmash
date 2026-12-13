extends Node2D

var mouse_on = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and mouse_on:
		while Input.is_action_pressed("click"):
			print(str(clamp(snapped(get_angle_to(get_global_mouse_position()),PI/10) + PI/2, -PI/2, PI/2)))
			#print(str(clamp(get_angle_to(get_local_mouse_position()), -PI/2, PI/2)))
			#print(str(clamp(snapped(get_angle_to(get_local_mouse_position()), PI/10), -PI/2, PI/2)))
			$Sprite2D.rotation = clamp((get_angle_to(get_global_mouse_position())) + PI/2, -PI/2, PI/2)
			await get_tree().process_frame



func _on_area_2d_mouse_entered() -> void:
	mouse_on = true


func _on_area_2d_mouse_exited() -> void:
	mouse_on = false
