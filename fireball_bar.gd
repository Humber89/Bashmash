extends Node2D

var mouse_on = false
var mana_use := 0

@export var wizzy : Node2D

func _process(_delta: float) -> void:
	if mana_use < wizzy.mana:
		$TextureButton.disabled = false
	else:
		$TextureButton.disabled = true

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and mouse_on:
		while Input.is_action_pressed("click"):
			$Demon.position.y = clamp(get_local_mouse_position().y -48,-14,104)
			mana_use = 100 - clamp(($Demon.position.y + 14), 0, 95)
			print(str(mana_use))
			await get_tree().process_frame

func _on_area_2d_mouse_entered() -> void:
	mouse_on = true


func _on_area_2d_mouse_exited() -> void:
	mouse_on = false


func _on_texture_button_pressed() -> void:
	if wizzy.mana >= mana_use:
		wizzy.mana -= mana_use
		print(str(mana_use), " mana used")
