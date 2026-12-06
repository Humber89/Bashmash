extends CharacterBody2D

var health = 100

func damage(amount):
	health -= amount
	damage_flash()
	if health <= 0:
		queue_free()


func damage_flash():
	$Icon.modulate = Color(4.823, 4.823, 4.823)
	await get_tree().create_timer(.15).timeout
	$Icon.modulate = Color("ff000f")
