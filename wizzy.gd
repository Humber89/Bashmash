extends CharacterBody2D

@export var speed := 16000.0
@export var move_range := 250
@export var dmg := 10
@export var max_health := 300
var mana = 100

var health = 300
var dead := false

enum states{moving, attacking, ability, no_target}
var current_state : states = states.moving

var target_enemy : Node2D = null

var steps : float = 0
var flip : int = 1

var shielded := false

var projectile = preload("uid://dyrw5sncr5sfn")
var fireball_projectile = preload("res://Fireball_shot.tscn")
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
		$Nav.target_position = target_enemy.global_position
		if position.distance_to($Nav.target_position) >= move_range:
			velocity = to_local($Nav.get_next_path_position()).normalized() * speed * delta
			current_state = states.moving
			steps += delta
			
			if velocity.x > 0:
				$Icon.flip_h = false
				flip = 1
				$MagicOrigin.position = Vector2(46,-34)
			else:
				$Icon.flip_h = true
				flip = -1
				$MagicOrigin.position = Vector2(-46,-34)
		else:
			if current_state != states.attacking:
				steps = 0
			velocity = velocity * Vector2(1.0/2,1.0/2)
			current_state = states.attacking
			steps += delta
			if position.x < target_enemy.position.x:
				$Icon.flip_h = false
				flip = 1
				$MagicOrigin.position = Vector2(32,-63)
			else:
				$Icon.flip_h = true
				flip = -1
				$MagicOrigin.position = Vector2(-32,-63)
		
		if current_state == states.attacking and $Attack.time_left == 0:
			steps = 0
			fire_projectile()
			$Attack.start()
	
	
	if current_state == states.moving:
		$Icon.rotation = sin( (PI/2) * steps) * (PI/12) * flip
	elif current_state == states.attacking:
		$Icon.rotation = ((sin((PI) * steps)) * (PI/12)) * flip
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

func fire_projectile():
	if mana >= 10:
		mana -= 10
		var pro = projectile.instantiate()
		pro.trajectory = $MagicOrigin.global_position.direction_to(target_enemy.position)
		get_parent().add_child(pro)
		pro.position = $MagicOrigin.global_position


func damage(amount):
	if shielded:
		if mana - amount >= 0:
			mana -= amount
		else:
			health -= (amount - mana) * 2
			mana = 0
	else:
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


func _on_mana_button_pressed() -> void:
	mana = clamp(mana + 4, 0, 100)


func _on_heal_button_wizzy_pressed() -> void:
	if $"../../../Health_bar_manager/heal_button_Wizzy".boost:
		heal(200)
	else:
		heal(100)

func _on_mana_shield_switch_toggled(toggled_on: bool) -> void:
	shielded = toggled_on

func fireball(mana_spent : int):
	var fire = fireball_projectile.instantiate()
	if target_enemy:
		fire.trajectory = $MagicOrigin.global_position.direction_to(target_enemy.position)
	else:
		fire.trajectory = Vector2(0,1)
	fire.dmg = mana_spent
	get_parent().add_child(fire)
	fire.position = $MagicOrigin.global_position

func _on_timer_new_round() -> void:
	dead = false
	health = clamp(health + (max_health / 2.0), 0, max_health)
