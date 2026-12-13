extends Node2D

var number1 = randi_range(1,99)
var number2 = randi_range(1,99)
var correct = randi_range(1,3)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Problem.text = str(number1, " + ", number2)
	match correct:
		1:
			$Button.text = str(number1 + number2)
			var two = randi_range(-10,10)
			while two == 0:
				two = randi_range(-10,10)
			var three = randi_range(-10,10)
			while three == 0 or three == two:
				three = randi_range(-10,10)
			$Button2.text = str(number1 + number2 + randi_range(-10,10))
			$Button2.text = str(number1 + number2 + randi_range(-10,10))
		2:
			$Button2.text = str(number1 + number2)
			var two = randi_range(-10,10)
			while two == 0:
				two = randi_range(-10,10)
			var three = randi_range(-10,10)
			while three == 0 or three == two:
				three = randi_range(-10,10)
			$Button.text = str(number1 + number2 + randi_range(-10,10))
			$Button2.text = str(number1 + number2 + randi_range(-10,10))
		3:
			$Button3.text = str(number1 + number2)
			var two = randi_range(-10,10)
			while two == 0:
				two = randi_range(-10,10)
			var three = randi_range(-10,10)
			while three == 0 or three == two:
				three = randi_range(-10,10)
			$Button2.text = str(number1 + number2 + randi_range(-10,10))
			$Button.text = str(number1 + number2 + randi_range(-10,10))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	pass # Replace with function body.


func _on_button_2_pressed() -> void:
	pass # Replace with function body.


func _on_button_3_pressed() -> void:
	pass # Replace with function body.
