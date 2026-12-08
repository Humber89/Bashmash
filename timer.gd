extends Node2D

signal next_wave
var wave_timer := 0
@export var spawn_points : Array[Node2D]
@export var enemy_pool : Array[PackedScene]
@export var weights : Array[int] ##must corespond with enemy_pool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wave_timer -= delta
	$Label.text = str(int(ceil(wave_timer)))
	if wave_timer <= 0:
		wave_timer = 8.0
		var spawns = generate_enemies(4)
		spawn_points.shuffle()
		var i = 0
		for sp in spawns:
			spawn_points[i%spawn_points.size()].spawn(sp)
			i += 1
			
		next_wave.emit()

func generate_enemies(value : int) -> Array[Node2D]:
	var eject = 60
	var ret : Array[Node2D]
	var val = value
	while true:
		var rand_pick = randi_range(0, weights.size() - 1)
		if weights[rand_pick] <= val:
			val -=  weights[rand_pick]
			ret.append(enemy_pool[rand_pick])
			if val == 0:
				return ret
			eject -= 1
			if eject <= 0:
				return ret
	return ret
