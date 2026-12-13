extends Node2D

var menu = preload("res://main_menu.tscn")

signal to_menu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if $"../SubViewportContainer/SubViewport/Knight".dead and $"../SubViewportContainer/SubViewport/Wizzy".dead and $"../SubViewportContainer/SubViewport/Bunnal".dead and $"../SubViewportContainer/SubViewport/Stag".dead:
		show()
		get_tree().paused = true
		$Label2.text = "YOU LOSE"
		$Label3.text = str("ROUND: ", $"../Timer".round_num, "\nENEMIES KILLED: ", $"../Timer".enemies_made)

func win():
	show()
	get_tree().paused = true
	$Label2.text = "YOU WIN"
	$Label3.text = str("ROUND: ", $"../Timer".round_num, "\nENEMIES KILLED: ", $"../Timer".enemies_made)


func _on_confirm_pressed() -> void:
	get_tree().paused = false
	to_menu.emit()
	#get_tree().paused = true
	#get_tree().change_scene_to_file.call_deferred("res://main_menu.tscn")
