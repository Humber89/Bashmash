extends TextureButton

var heat := 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible:
		heat += delta * 7
		$HeatBar.value = heat
		if button_pressed and is_hovered():
			$HeatBar.position = Vector2(21,33)
		else:
			$HeatBar.position = Vector2(24,24)
		
		if heat >= 100:
			heat = 0
			for hero in get_tree().get_nodes_in_group("Player"):
				hero.damage(20)


func _on_pressed() -> void:
	heat = clamp(heat - 10, 0, 100)
