extends TextureButton

@export var wizzy : Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	disabled = wizzy.dead
	
	$ManaBar.value = wizzy.mana
	if button_pressed and is_hovered():
		$ManaBar.position = Vector2(21,33)
	else:
		$ManaBar.position = Vector2(24,24)
		
