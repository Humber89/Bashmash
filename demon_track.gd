extends Node2D

var mouse_on = false
var held = false
@export var speed = 5

signal summon_demon

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not held:
		$Demon.position.y = clamp($Demon.position.y - (delta * speed), -14, 104)
	if $Demon.position.y == -14 and not held:
		print("IM READY")
		await get_tree().create_timer(.5).timeout
		if $Demon.position.y == -14:
			summon_demon.emit()
			print("IM SUMMONED")
			$Demon.position.y = 104

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and mouse_on:
		while Input.is_action_pressed("click"):
			$Demon.position.y = clamp(get_local_mouse_position().y -48,-14,104)
			held = true
			await get_tree().process_frame
		held = false

func _on_area_2d_mouse_entered() -> void:
	mouse_on = true


func _on_area_2d_mouse_exited() -> void:
	mouse_on = false
