extends TextureButton

var norm_texture = preload("uid://d2ibsqor7e1pe")

var time := randf_range(30,40)

func _ready() -> void:
	disable_loop()

func _process(delta: float) -> void:
	if visible:
		time -= delta

func _on_pressed() -> void:
	disabled = true

func disable_loop():
	while true:
		disabled = true
		time = randf_range(30,40)
		while time > 0:
			await get_tree().process_frame
		disabled = false
		await get_tree().create_timer(3).timeout
		if not disabled:
			disabled = true
			if get_tree().get_nodes_in_group("Player"):
				var hero_hit = get_tree().get_nodes_in_group("Player").pick_random()
				poison(hero_hit)

func poison(target : Node2D):
	for i in range(0,14):
		target.damage(5)
		await get_tree().create_timer(.33).timeout
