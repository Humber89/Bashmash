extends Node2D

signal next_wave
var wave_timer := 8.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wave_timer -= delta
	$Label.text = str(int(ceil(wave_timer)))
	if wave_timer <= 0:
		next_wave.emit()
