extends Node2D

var number1 = randi_range(1,99)
var number2 = randi_range(1,99)
var correct = randi_range(1,3)
@export var bunnal : Node2D
var force_disable = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_problem()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if bunnal.dead:
		$Button.disabled = true
		$Button2.disabled = true
		$Button3.disabled = true
		$Sprite2D.modulate = Color(0.454, 0.454, 0.454)
		$Problem.text = "=DEAD"
	elif not force_disable:
		$Button.disabled = false
		$Button2.disabled = false
		$Button3.disabled = false
		$Sprite2D.modulate = Color(1, 1, 1, 1)
		$Problem.text = str(number1, " + ", number2)


func _on_button_pressed() -> void:
	$Button.disabled = true
	$Button2.disabled = true
	$Button3.disabled = true
	force_disable = true
	if correct == 1:
		$Sprite2D.modulate = Color(0.0, 2.296, 0.092)
		for player in get_tree().get_nodes_in_group("Player"):
			player.heal(60)
		await get_tree().create_timer(.5).timeout
		$Button.disabled = false
		$Button.disabled = false
		$Button.disabled = false
		force_disable = false
		$Sprite2D.modulate = Color(1.0, 1.0, 1.0)
		new_problem()
	else:
		$Sprite2D.modulate = Color(2.296, 0.0, 0.486)
		await get_tree().create_timer(5).timeout
		$Sprite2D.modulate = Color(1.0, 1.0, 1.0)
		$Button.disabled = false
		$Button.disabled = false
		$Button.disabled = false
		force_disable = false
		new_problem()


func _on_button_2_pressed() -> void:
	$Button.disabled = true
	$Button2.disabled = true
	$Button3.disabled = true
	force_disable = true
	if correct == 2:
		$Sprite2D.modulate = Color(0.0, 2.296, 0.092)
		for player in get_tree().get_nodes_in_group("Player"):
			player.heal(60)
		await get_tree().create_timer(.5).timeout
		$Button.disabled = false
		$Button.disabled = false
		$Button.disabled = false
		force_disable = false
		$Sprite2D.modulate = Color(1.0, 1.0, 1.0)
		new_problem()
	else:
		$Sprite2D.modulate = Color(2.296, 0.0, 0.486)
		await get_tree().create_timer(5).timeout
		$Sprite2D.modulate = Color(1.0, 1.0, 1.0)
		$Button.disabled = false
		$Button.disabled = false
		$Button.disabled = false
		force_disable = false
		new_problem()


func _on_button_3_pressed() -> void:
	$Button.disabled = true
	$Button2.disabled = true
	$Button3.disabled = true
	force_disable = true
	if correct == 3:
		$Sprite2D.modulate = Color(0.0, 2.296, 0.092)
		for player in get_tree().get_nodes_in_group("Player"):
			player.heal(60)
		await get_tree().create_timer(.5).timeout
		$Button.disabled = false
		$Button.disabled = false
		$Button.disabled = false
		force_disable = false
		$Sprite2D.modulate = Color(1.0, 1.0, 1.0)
		new_problem()
	else:
		$Sprite2D.modulate = Color(2.296, 0.0, 0.486)
		await get_tree().create_timer(5).timeout
		$Sprite2D.modulate = Color(1.0, 1.0, 1.0)
		$Button.disabled = false
		$Button.disabled = false
		$Button.disabled = false
		force_disable = false
		new_problem()

func new_problem():
	number1 = randi_range(1,99)
	number2 = randi_range(1,99)
	correct = randi_range(1,3)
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
			$Button2.text = str(number1 + number2 + two)
			$Button3.text = str(number1 + number2 + three)
		2:
			$Button2.text = str(number1 + number2)
			var two = randi_range(-10,10)
			while two == 0:
				two = randi_range(-10,10)
			var three = randi_range(-10,10)
			while three == 0 or three == two:
				three = randi_range(-10,10)
			$Button.text = str(number1 + number2 + two)
			$Button3.text = str(number1 + number2 + three)
		3:
			$Button3.text = str(number1 + number2)
			var two = randi_range(-10,10)
			while two == 0:
				two = randi_range(-10,10)
			var three = randi_range(-10,10)
			while three == 0 or three == two:
				three = randi_range(-10,10)
			$Button2.text = str(number1 + number2 + two)
			$Button.text = str(number1 + number2 + three)
