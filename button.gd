extends TextureButton

var time := 12.0

func _process(delta: float) -> void:
	time -= delta

func _on_pressed() -> void:
	disabled = true
	time = 10
	while time > 0:
		await get_tree().process_frame
	disabled = false


func _on_timer_next_wave(time_left: float) -> void:
	time -= time_left
