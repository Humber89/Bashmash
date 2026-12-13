extends CharacterBody2D

@export var speed := 16000.0
@export var move_range := 150
@export var dmg := 10
@export var max_health := 500

var health = 500
var dead := false

enum states{moving, attacking, ability, no_target}
var current_state : states = states.moving

var target_enemy : Node2D = null

var steps : float = 0
var flip : int = 1

var base_atk_speed = .666
var boost_atk_speed_amount = 2

var attack_lock := false

func _physics_process(delta: float) -> void:
	z_index = int($Icon.global_position.y / 5)
	handle_mortality()
	#print(str(target_enemy))
	if dead:
		return
	if target_enemy == null:
		target_enemy = find_target()
		steps = 0
		current_state = states.no_target
		velocity = Vector2.ZERO
	else:
		if target_enemy.global_position.x > position.x:
			$Nav.target_position = Vector2(target_enemy.global_position.x - move_range, target_enemy.global_position.y)
		else:
			$Nav.target_position = Vector2(target_enemy.global_position.x + move_range*.3 , target_enemy.global_position.y)
		
		if position.distance_to($Nav.target_position) >= move_range and not attack_lock:
			velocity = to_local($Nav.get_next_path_position()).normalized() * speed * delta
			current_state = states.moving
			steps += delta
			
			if velocity.x > 0:
				$Icon.flip_h = false
				flip = 1
			else:
				$Icon.flip_h = true
				flip = -1
		else:
			velocity = velocity * Vector2(.5, .5)
			current_state = states.attacking
			steps += delta
			if position.x < target_enemy.position.x:
				$Icon.flip_h = false
				flip = 1
			else:
				$Icon.flip_h = true
				flip = -1
		
		
		if current_state == states.attacking and $Attack.time_left == 0:
			steps = 0
			delay_damage()
			$Attack.start()
			
			
			
	
	
	if current_state == states.moving:
		$Icon.rotation = sin( (4 * PI) * steps) * (PI/12) * flip
	elif current_state == states.attacking:
		$Icon.rotation = (sin( (3 * PI * (base_atk_speed/$Attack.wait_time)) * steps + (PI/9.245)) * (PI/-8) + (PI/24)) * flip
	else:
		$Icon.rotation = 0
	move_and_slide()


func find_target():
	var available_enemies = get_tree().get_nodes_in_group("Enemy")
	if available_enemies.size() == 0:
		#print("no list")
		return null
	var total_distance : float = 0
	for enemy in available_enemies:
		total_distance += enemy.global_position.distance_to(global_position)
	var random_num = randf_range(0,available_enemies.size() - 1)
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

func delay_damage():
	attack_lock = true
	await get_tree().create_timer(.464 / (base_atk_speed/$Attack.wait_time)).timeout
	attack_lock = false
	if target_enemy != null:
		target_enemy.damage(dmg)


func damage(amount):
	health -= amount
	damage_flash()
	if health <= 0:
		dead = true

func heal(amount):
	health = clamp(health + amount, 0, max_health)

func handle_mortality():
	if dead:
		$dead.show()
		$Icon.hide()
		if is_in_group("Player"):
			remove_from_group("Player")
	else:
		$dead.hide()
		$Icon.show()
		if not is_in_group("Player"):
			add_to_group("Player")

func damage_flash():
	$Icon.modulate = Color(4.823, 4.823, 4.823)
	await get_tree().create_timer(.15).timeout
	$Icon.modulate = Color("ffffff")


func _on_speedup_button_pressed() -> void:
	$Attack.wait_time = base_atk_speed / boost_atk_speed_amount
	speed *= 2
	await get_tree().create_timer(2).timeout
	#steps = 0
	$Attack.wait_time = base_atk_speed
	speed /= 2


func _on_heal_button_spirose_pressed() -> void:
	if $"../../../Health_bar_manager/heal_button_Spirose".boost:
		heal(200)
	else:
		heal(100)


func _on_timer_new_round() -> void:
	dead = false
	health = clamp(health + (max_health / 2.0), 0, max_health)

func dash(angle : Vector2):
	$Dashhit.target_position = Vector2(angle.x * 100, angle.y * 100)
	var all_hit : Array[Node2D]
	while $Dashhit.is_colliding():
		$Dashhit.force_raycast_update()
		var hit = $Dashhit.get_collider()
		if hit == null:
			break
		$Dashhit.add_exception(hit)
		if hit.is_in_group("Enemy"):
			all_hit.append(hit)
	for i in range(0,5):
		await get_tree().process_frame
	for enemy in all_hit:
		enemy.damage(10)
	all_hit = all_hit.filter(func(node): return is_instance_valid(node))
	if all_hit:
		target_enemy = all_hit[all_hit.size()-1]
