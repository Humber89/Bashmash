extends Node2D

@export var cards : Array[Card]
var been_shown = false
var force_pause = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if visible and not been_shown:
		been_shown = true
		force_pause = true
		get_tree().paused = true
		
		cards.shuffle()
		$Panel/TextureRect.texture = cards[0].icon
		$Panel/Label.text = cards[0].description


func _on_confirm_pressed() -> void:
	print(cards[0].description)
	get_node("../" + cards[0].node_to_show).show()
	cards.remove_at(0)
	been_shown = false
	force_pause = false
	get_tree().paused = false
	hide()
