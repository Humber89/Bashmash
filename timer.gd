extends Node2D

signal next_wave(time_left : float)
var wave_timer := 0.1
var value_boost := 0
var wave := -1
var round_num := 1
@export var spawn_points : Array[Node2D]
@export var enemy_pool : Array[PackedScene]
@export var weights : Array[int] ##must corespond with enemy_pool
var ramon = preload("uid://beu150xj7r6co")
signal new_round
var enemies_made := 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wave_timer -= delta
	if wave != 4:
		$Label.text = str(int(ceil(wave_timer)))
	else:
		$Label.text = "X"
	if (wave_timer <= 0 and wave < 4) or (get_tree().get_nodes_in_group("Enemy").size() == 0):
		
		if wave == 4:
			if round_num == 3 or round_num == 5 or round_num == 7:
				$"../CursedPick".show()
			elif round_num != 9:
				$"../Pick".show()
			else:
				$"../End".win()
			round_num += 1
			new_round.emit()
		
		wave = (wave + 1) % 5
		match wave: #controls light dots
			0:
				$dot1.hide()
				$dot2.hide()
				$dot3.hide()
				$dot4.hide()
				value_boost = 0
			1:
				$dot1.show()
				$dot2.hide()
				$dot3.hide()
				$dot4.hide()
				value_boost = 0
			2:
				$dot1.show()
				$dot2.show()
				$dot3.hide()
				$dot4.hide()
				value_boost = 0
			3:
				$dot1.show()
				$dot2.show()
				$dot3.show()
				$dot4.hide()
				value_boost = 1
			4:
				$dot1.show()
				$dot2.show()
				$dot3.show()
				$dot4.show()
				value_boost = 1
		var spawns = generate_enemies(2 + value_boost + round_num)
		value_boost += 1
		spawn_points.shuffle()
		var i = 0
		for sp in spawns:
			spawn_points[i%spawn_points.size()].spawn(sp)
			i += 1
		
		next_wave.emit(wave_timer)
		wave_timer = 8.0
		

func generate_enemies(value : int) -> Array[PackedScene]:
	var ret : Array[PackedScene]
	var val = value
	for i in range(0,60):
		var rand_pick = randi_range(0, weights.size() - 1)
		if weights[rand_pick] * 2 <= val and randi_range(wave,6) == 6 and round_num >= 3:
			val -=  weights[rand_pick] * 2
			
			var mod = enemy_pool[rand_pick].instantiate()
			mod.health *= 2
			mod.dmg *= 2
			mod.speed *= 1.5
			mod.modulate = Color("4b4b4b")
			for child in mod.get_children():
				child.owner = mod
			var packed = PackedScene.new()
			packed.pack(mod)
			ret.append(packed)
			if val == 0:
				enemies_made += ret.size()
				return ret
		elif weights[rand_pick] <= val:
			val -=  weights[rand_pick]
			
			
			ret.append(enemy_pool[rand_pick])
			if val == 0:
				enemies_made += ret.size()
				return ret
	enemies_made += ret.size()
	return ret


func _on_demon_track_summon_demon() -> void:
	enemies_made += 1
	spawn_points.pick_random().spawn(ramon)
