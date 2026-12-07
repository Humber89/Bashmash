extends TextureButton



func _on_pressed() -> void:
	disabled = true
	await get_tree().create_timer(10).timeout
	disabled = false
