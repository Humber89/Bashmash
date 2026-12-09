extends Node2D

signal next_wave
var wave_timer := 0.1
var value_boost := 0
var wave_round := 0
@export var spawn_points : Array[Node2D]
@export var enemy_pool : Array[PackedScene]
@export var weights : Array[int] ##must corespond with enemy_pool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wave_timer -= delta
	if wave_round != 4:
		$Label.text = str(int(ceil(wave_timer)))
	else:
		$Label.text = "X"
	if wave_timer <= 0 and (wave_round < 4 or get_tree().get_nodes_in_group("Enemy").size() == 0):
		wave_timer = 8.0
		if wave_round == 4:
			get_tree().paused = true
		wave_round = (wave_round + 1) % 5
		var spawns = generate_enemies(4 + value_boost)
		value_boost += 1
		spawn_points.shuffle()
		var i = 0
		for sp in spawns:
			spawn_points[i%spawn_points.size()].spawn(sp)
			i += 1
		match wave_round: #controls light dots
			0:
				$dot1.hide()
				$dot2.hide()
				$dot3.hide()
				$dot4.hide()
			1:
				$dot1.show()
				$dot2.hide()
				$dot3.hide()
				$dot4.hide()
			2:
				$dot1.show()
				$dot2.show()
				$dot3.hide()
				$dot4.hide()
			3:
				$dot1.show()
				$dot2.show()
				$dot3.show()
				$dot4.hide()
			4:
				$dot1.show()
				$dot2.show()
				$dot3.show()
				$dot4.show()
		next_wave.emit()

func generate_enemies(value : int) -> Array[PackedScene]:
	var ret : Array[PackedScene]
	var val = value
	for i in range(0,60):
		var rand_pick = randi_range(0, weights.size() - 1)
		if weights[rand_pick] <= val:
			val -=  weights[rand_pick]

			ret.append(enemy_pool[rand_pick])
			if val == 0:
				return ret
	return ret
