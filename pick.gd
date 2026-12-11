extends Node2D

@export var cards : Array[Card]
var been_shown = false
var force_pause = false
var wait_time := 0.0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wait_time += delta
	if visible and not been_shown:
		wait_time = 0.0
		been_shown = true
		force_pause = true
		get_tree().paused = true
		
		cards.shuffle()
		$Panel/TextureRect.texture = cards[0].icon
		$Panel/Label.text = cards[0].description
		if cards.size() > 1:
			$Panel2/TextureRect.texture = cards[1].icon
			$Panel2/Label.text = cards[1].description
		else:
			$Panel2/TextureRect.texture = cards[0].icon
			$Panel2/Label.text = cards[0].description
		if cards.size() > 2:
			$Panel3/TextureRect.texture = cards[2].icon
			$Panel3/Label.text = cards[2].description
		else:
			$Panel3/TextureRect.texture = cards[0].icon
			$Panel3/Label.text = cards[0].description


func _on_button_pressed() -> void:
	if wait_time > .5:
		print(cards[0].description)
		get_node("../" + cards[0].node_to_show).show()
		cards.remove_at(0)
		been_shown = false
		force_pause = false
		get_tree().paused = false
		hide()


func _on_button_2_pressed() -> void:
	if wait_time > .5:
		if cards.size() > 1:
			print(cards[1].description)
			get_node("../" + cards[1].node_to_show).show()
			cards.remove_at(1)
			been_shown = false
			force_pause = false
			get_tree().paused = false
			hide()
		else:
			print(cards[0].description)
			get_node("../" + cards[0].node_to_show).show()
			cards.remove_at(0)
			been_shown = false
			force_pause = false
			get_tree().paused = false
			hide()


func _on_button_3_pressed() -> void:
	if wait_time > .5:
		if cards.size() > 2:
			print(cards[2].description)
			get_node("../" + cards[2].node_to_show).show()
			cards.remove_at(2)
			been_shown = false
			force_pause = false
			get_tree().paused = false
			hide()
		else:
			print(cards[0].description)
			get_node("../" + cards[0].node_to_show).show()
			cards.remove_at(0)
			been_shown = false
			force_pause = false
			get_tree().paused = false
			hide()
