extends Node2D

var mouse_on = false

@export var stag : Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _input(event: InputEvent) -> void:
	if not visible:
		stag.mult = 1
	if event is InputEventMouseButton and mouse_on:
		while Input.is_action_pressed("click"):
			$Slider.position.y = clamp(get_local_mouse_position().y, 23,68)
			stag.mult = ((4.0*($Slider.position.y)*($Slider.position.y))-(111.0*($Slider.position.y)) + 4232.0)/7590.0
			await get_tree().process_frame

func _on_area_2d_mouse_entered() -> void:
	mouse_on = true


func _on_area_2d_mouse_exited() -> void:
	mouse_on = false
