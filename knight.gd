extends CharacterBody2D

@export var speed := 16000.0
@export var move_range := 150
@export var damage := 10

enum states{moving, attacking, ability}
var current_state : states = states.moving

var target_enemy : Node2D = null


func _physics_process(delta: float) -> void:
	print(str(target_enemy))
	if target_enemy == null:
		target_enemy = find_target()
	else:
		$Nav.target_position = target_enemy.global_position
		if position.distance_to($Nav.target_position) >= move_range:
			velocity = to_local($Nav.get_next_path_position()).normalized() * speed * delta
			current_state = states.moving
		else:
			velocity = Vector2.ZERO
			current_state = states.attacking
		
		if current_state == states.attacking and $Attack.time_left == 0:
			target_enemy.damage(damage)
			$Attack.start()
		
	move_and_slide()


func find_target():
	var available_enemies = get_tree().get_nodes_in_group("Enemy")
	if available_enemies.size() == 0:
		print("no list")
		return null
	var total_distance : float = 0
	for enemy in available_enemies:
		total_distance += enemy.global_position.distance_to(global_position)
	var random_num = randf()
	var chance_count : float = 0
	var chances : Array[float]
	for enemy in available_enemies:
		chance_count += (total_distance - enemy.global_position.distance_to(global_position))/total_distance
		chances.append(chance_count)
	var min_greater_than_rand_index = 0
	var index = 0
	for c in chances:
		if c >= random_num:
			min_greater_than_rand_index = index
			return available_enemies[min_greater_than_rand_index]
		index += 1
	print("how did we get here")
	return available_enemies[0]
