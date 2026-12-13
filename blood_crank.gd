extends Node2D

var mouse_on = false
var checkpoint1 = false
var checkpoint2 = false
var checkpoint3 = false

@export var bunnal : Node2D

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and mouse_on:
		while Input.is_action_pressed("click"):
			$Icon.rotation = $Icon.global_position.angle_to_point(get_global_mouse_position())
			#print(str($Icon.rotation/PI), " PI")
			if $Icon.rotation > (PI/2) and  $Icon.rotation < (3* PI/4):
				checkpoint1 = true
				#print("check1")
			if $Icon.rotation > (-PI) and  $Icon.rotation < (-3* PI/4):
				checkpoint2 = true
				#print("check2")
			if $Icon.rotation > (-PI/2) and  $Icon.rotation < (-PI/4):
				checkpoint3 = true
				#print("check3")
			if $Icon.rotation > (-PI/6) and $Icon.rotation < (PI/6) and checkpoint1 and checkpoint2 and checkpoint3:
				if not bunnal.dead:
					if bunnal.health > 40:
						bunnal.damage(40)
					else:
						bunnal.damage(bunnal.health - 1)
					bunnal.blood_explosion()
				checkpoint1 = false
				checkpoint2 = false
				checkpoint3 = false
			await get_tree().process_frame

func _on_area_2d_mouse_entered() -> void:
	mouse_on = true


func _on_area_2d_mouse_exited() -> void:
	mouse_on = false
