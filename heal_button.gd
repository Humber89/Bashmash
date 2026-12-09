extends TextureButton

var boost_texture = preload("uid://drsc7vav7w417")
var norm_texture = preload("uid://d2ibsqor7e1pe")
var boost := false
var local_off = false
static var off = false

func _ready() -> void:
	while true:
		await get_tree().create_timer(randf_range(10,20)).timeout
		boost = true
		texture_normal = boost_texture
		await get_tree().create_timer(2).timeout
		boost = false
		texture_normal = norm_texture

func _process(_delta: float) -> void:
	if off or local_off:
		disabled = true
	else:
		disabled = false

func _on_pressed() -> void:
	off = true
	await get_tree().create_timer(10).timeout
	off = false
