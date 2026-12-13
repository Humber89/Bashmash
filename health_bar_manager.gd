extends Node2D

var bunnal_just_rev = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Wizzy_bar.max_value = $"../SubViewportContainer/SubViewport/Wizzy".max_health
	$Spirose_bar.max_value = $"../SubViewportContainer/SubViewport/Knight".max_health
	$Bunnal_bar.max_value = $"../SubViewportContainer/SubViewport/Bunnal".max_health
	$Stag_bar.max_value = $"../SubViewportContainer/SubViewport/Stag".max_health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$Wizzy_bar.value = $"../SubViewportContainer/SubViewport/Wizzy".health
	$Spirose_bar.value = $"../SubViewportContainer/SubViewport/Knight".health
	$Bunnal_bar.value = $"../SubViewportContainer/SubViewport/Bunnal".health
	$Stag_bar.value = $"../SubViewportContainer/SubViewport/Stag".health
	$heal_button_Bunnal.local_off = $"../SubViewportContainer/SubViewport/Bunnal".dead
	$heal_button_Wizzy.local_off = $"../SubViewportContainer/SubViewport/Wizzy".dead
	$heal_button_Stag.local_off = $"../SubViewportContainer/SubViewport/Stag".dead
	$heal_button_Spirose.local_off = $"../SubViewportContainer/SubViewport/Knight".dead
	if $"../SubViewportContainer/SubViewport/Stag".shield == 2:
		$Stag_bar.tint_progress = Color(0.0, 3.028, 18.892)
	else:
		$Stag_bar.tint_progress = Color("ffffff")
	if $"../SubViewportContainer/SubViewport/Bunnal".dead:
		$heal_button_Bunnal.off = true
		bunnal_just_rev = false
	elif not bunnal_just_rev:
		bunnal_just_rev = true
		$heal_button_Bunnal.off = false
	if $"../SubViewportContainer/SubViewport/Wizzy".shielded:
		if $"../SubViewportContainer/SubViewport/Wizzy".mana > 0:
			$Wizzy_bar.tint_progress = Color(0.0, 3.028, 18.892)
		else:
			$Wizzy_bar.tint_progress = Color("909090")
	else:
		$Wizzy_bar.tint_progress = Color("ffffff")
		#test
