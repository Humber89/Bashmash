extends TextureButton

var norm_texture = preload("uid://d2ibsqor7e1pe")
var local_off = false
static var off = false

var time := randf_range(30,40)
var random_time_loop = 0

func _process(delta: float) -> void:
	time -= delta
	random_time_loop = fmod(random_time_loop + delta, 30)
	if off or local_off:
		disabled = true
	else:
		disabled = false

func _on_pressed() -> void:
	off = true
	time = randf_range(30,40)
	while time > 0:
		await get_tree().process_frame
	off = false
