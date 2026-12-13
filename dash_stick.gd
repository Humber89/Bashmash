extends Node2D

var mouse_on = false
var aim := Vector2(0,0)
@export var spirose : Node2D

var normal = preload("res://art/joystick_dash_stick.png")
var off = preload("res://art/joystick_dash_cool.png")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if spirose.dead:
		$stick.texture = off
	elif $stick.texture != normal:
		$stick.texture = normal

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and mouse_on and not spirose.dead:
		while Input.is_action_pressed("click"):
			$stick.position.x = clamp(get_local_mouse_position().x, -36,36)
			$stick.position.y = clamp(get_local_mouse_position().y, -33,33)
			aim = Vector2($stick.position.x/36, $stick.position.y/33)
			await get_tree().process_frame
		$stick.position = Vector2(0,0)
		if not spirose.dead:
			spirose.dash(aim)
			for i in range(0,5):
				spirose.position += aim * 20
				await get_tree().process_frame

func _on_area_2d_mouse_entered() -> void:
	mouse_on = true


func _on_area_2d_mouse_exited() -> void:
	mouse_on = false
