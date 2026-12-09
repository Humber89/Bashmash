extends TextureButton

var boost_texture = preload("uid://drsc7vav7w417")
var norm_texture = preload("uid://d2ibsqor7e1pe")
var boost := false
var local_off = false
static var off = false

var time = 10.0
var rand_time = randf_range(10,20)
var random_time_loop = 0

func _ready() -> void:
	while true:
		while random_time_loop < rand_time:
			await get_tree().process_frame
		rand_time = randf_range(10,20)
		boost = true
		texture_normal = boost_texture
		await get_tree().create_timer(2).timeout
		random_time_loop = 0
		boost = false
		texture_normal = norm_texture

func _process(delta: float) -> void:
	time -= delta
	random_time_loop = fmod(random_time_loop + delta, 30)
	if off or local_off:
		disabled = true
	else:
		disabled = false

func _on_pressed() -> void:
	off = true
	time = 10
	while time > 0:
		await get_tree().process_frame
	off = false


func _on_timer_next_wave(time_left: float) -> void:
	time -= time_left
