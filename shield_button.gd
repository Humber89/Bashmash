extends TextureButton

var time := 12.0
var force_disable := false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time -= delta
	if $"../SubViewportContainer/SubViewport/Stag".dead:
		disabled = true
	elif not force_disable:
		disabled = false


func _on_pressed() -> void:
	disabled = true
	force_disable = true
	if get_tree().get_nodes_in_group("Enemy"):
		get_tree().get_nodes_in_group("Enemy").pick_random().target_player = $"../SubViewportContainer/SubViewport/Stag"
	time = 12.0
	while time > 0:
		await get_tree().process_frame
	force_disable = false
	disabled = false


func _on_timer_next_wave(time_left: float) -> void:
	time -= time_left
