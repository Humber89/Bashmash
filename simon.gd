extends Node2D

var sequence : Array[int]
var input : Array[int]
var stage = 2

func _ready() -> void:
	
	stage = 2
	make_sequence(stage)

func make_sequence(num : int):
	await $Play.pressed
	input = []
	sequence = []
	$TextureButton.disabled = true
	$TextureButton2.disabled = true
	$TextureButton3.disabled = true
	$TextureButton4.disabled = true
	await get_tree().create_timer(.25).timeout
	for i in range(0,num):
		var random = randi_range(1,4)
		sequence.append(random)
		match random:
			1:
				$TextureButton.modulate = Color(18.892, 18.892, 18.892)
				await get_tree().create_timer(.25).timeout
				$TextureButton.modulate = Color(1, 1, 1)
			2:
				$TextureButton2.modulate = Color(18.892, 18.892, 18.892)
				await get_tree().create_timer(.25).timeout
				$TextureButton2.modulate = Color(1, 1, 1)
			3:
				$TextureButton3.modulate = Color(18.892, 18.892, 18.892)
				await get_tree().create_timer(.25).timeout
				$TextureButton3.modulate = Color(1, 1, 1)
			4:
				$TextureButton4.modulate = Color(18.892, 18.892, 18.892)
				await get_tree().create_timer(.25).timeout
				$TextureButton4.modulate = Color(1, 1, 1)
		await get_tree().create_timer(.25).timeout
		$TextureButton.disabled = false
		$TextureButton2.disabled = false
		$TextureButton3.disabled = false
		$TextureButton4.disabled = false


func _on_texture_button_pressed() -> void:
	input.append(1)
	$TextureButton.modulate = Color(18.892, 18.892, 18.892)
	await get_tree().create_timer(.25).timeout
	$TextureButton.modulate = Color(1, 1, 1)
	check()


func _on_texture_button_2_pressed() -> void:
	input.append(2)
	$TextureButton2.modulate = Color(18.892, 18.892, 18.892)
	await get_tree().create_timer(.25).timeout
	$TextureButton2.modulate = Color(1, 1, 1)
	check()


func _on_texture_button_3_pressed() -> void:
	input.append(3)
	$TextureButton3.modulate = Color(18.892, 18.892, 18.892)
	await get_tree().create_timer(.25).timeout
	$TextureButton3.modulate = Color(1, 1, 1)
	check()


func _on_texture_button_4_pressed() -> void:
	input.append(4)
	$TextureButton4.modulate = Color(18.892, 18.892, 18.892)
	await get_tree().create_timer(.25).timeout
	$TextureButton4.modulate = Color(1, 1, 1)
	check()

func check():
	var i = 0
	for item in input:
		if item != sequence[i]:
			wrong()
			break
		i += 1
	if input.size() == sequence.size():
		if stage == 4:
			var heroes = [$"../SubViewportContainer/SubViewport/Knight", $"../SubViewportContainer/SubViewport/Wizzy", $"../SubViewportContainer/SubViewport/Bunnal", $"../SubViewportContainer/SubViewport/Stag"]
			heroes.shuffle()
			for he in heroes:
				if he.dead:
					he.dead = false
					he.health += he.max_health * .25
					break
			stage = 1
		stage += 1
		make_sequence(stage)

func wrong():
	$TextureButton.disabled = true
	$TextureButton2.disabled = true
	$TextureButton3.disabled = true
	$TextureButton4.disabled = true
	$TextureButton.modulate = Color(3.127, 0.0, 0.0)
	$TextureButton2.modulate = Color(3.127, 0.0, 0.0)
	$TextureButton3.modulate = Color(3.127, 0.0, 0.0)
	$TextureButton4.modulate = Color(3.127, 0.0, 0.0)
	await get_tree().create_timer(.25).timeout
	$TextureButton.modulate = Color(1, 1, 1)
	$TextureButton2.modulate = Color(1, 1, 1)
	$TextureButton3.modulate = Color(1, 1, 1)
	$TextureButton4.modulate = Color(1, 1, 1)
	await get_tree().create_timer(.25).timeout
	stage = 2
	make_sequence(stage)
