extends TextureButton

var roll = randi_range(1,6)
@export var spirose : Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$Label.text = str(roll)
	if button_pressed and is_hovered():
		$Label.position.y = 10
	else:
		$Label.position.y = 9
	


func _on_pressed() -> void:
	if not spirose.dead:
		roll = randi_range(1,6)
		if spirose.target_enemy:
			spirose.target_enemy.damage(roll * 2)
		if roll == 1:
			spirose.damage(18)
