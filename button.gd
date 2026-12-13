extends TextureButton

var time := 12.0
var force_disable := false
func _process(delta: float) -> void:
	time -= delta
	if $"../SubViewportContainer/SubViewport/Knight".dead:
		disabled = true
	elif not force_disable:
		disabled = false

func _on_pressed() -> void:
	disabled = true
	force_disable = true
	time = 10
	while time > 0:
		await get_tree().process_frame
	disabled = false
	force_disable = false


func _on_timer_next_wave(time_left: float) -> void:
	time -= time_left
