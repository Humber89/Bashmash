extends Node2D

var mouse_on = false
var mana_use := 0

@export var wizzy : Node2D

func _process(_delta: float) -> void:
	if mana_use < wizzy.mana:
		$TextureButton.disabled = true
	else:
		$TextureButton.disabled = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and mouse_on:
		while Input.is_action_pressed("click"):
			$Demon.position.y = clamp(get_local_mouse_position().y -48,-14,104)
			mana_use = ($Demon.position.y + 14) * (100.0/118)
			await get_tree().process_frame

func _on_area_2d_mouse_entered() -> void:
	mouse_on = false


func _on_area_2d_mouse_exited() -> void:
	mouse_on = true


func _on_texture_button_pressed() -> void:
	pass # Replace with function body.
