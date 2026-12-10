extends CharacterBody2D

@export var speed := 10000.0
@export var health := 100
@export var move_range := 200
@export var ranged_dmg := 2
@export var melee_dmg := 10
var target_player : Node2D = null
var steps : float = 0
enum states{moving, attacking, ability, no_target}
var current_state : states = states.moving
var flip : int = 1
var attack_lock = false

var projectile = preload("uid://dahkbhbtvnwmk")

func _physics_process(delta: float) -> void:
	z_index = int($Icon.global_position.y / 5)
	if target_player == null:
		target_player = find_target()
		steps = 0
		current_state = states.no_target
		velocity = Vector2.ZERO
	elif target_player.dead:
		target_player = find_target()
		steps = 0
		current_state = states.no_target
		velocity = Vector2.ZERO
	else:
		$Nav.target_position = target_player.global_position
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
			if current_state != states.attacking:
				steps = 0
			velocity = velocity * Vector2(1.0/2,1.0/2)
			current_state = states.attacking
			steps += delta
		
		if current_state == states.attacking and $Attack.time_left == 0:
			steps = 0
			if target_player.global_position.distance_to(global_position) > 200:
				fire_projectile()
			else:
				delay_damage()
			$Attack.start()
	
	
	if current_state == states.moving:
		$Icon.rotation = sin( (2 * PI) * steps) * (PI/24) * flip
	elif current_state == states.attacking:
		$Icon.rotation = (abs((sin((PI) * steps)) * (PI/-16))) * flip
	else:
		$Icon.rotation = 0
	move_and_slide()

func damage(amount):
	health -= amount
	damage_flash()
	if health <= 0:
		queue_free()


func damage_flash():
	$Icon.modulate = Color(4.823, 4.823, 4.823)
	await get_tree().create_timer(.15).timeout
	$Icon.modulate = Color("ffffff")

func find_target():
	var available_players = get_tree().get_nodes_in_group("Player")
	if available_players.size() == 0:
		#print("no list")
		return null
	var closest : Node2D = available_players[0]
	for player in available_players:
		if min(player.global_position.distance_to(global_position) / player.health, closest.global_position.distance_to(global_position) / player.health) == player.global_position.distance_to(global_position) / player.health:
			closest = player
	return closest

func fire_projectile():
	var pro = projectile.instantiate()
	pro.dmg = ranged_dmg
	pro.trajectory = $MagicOrigin.global_position.direction_to(target_player.position)
	get_parent().add_child(pro)
	pro.position = $MagicOrigin.global_position

func delay_damage():
	attack_lock = false
	await get_tree().create_timer(.0625).timeout #FIX that value idk
	if target_player != null:
		target_player.damage(melee_dmg)
	attack_lock = true
