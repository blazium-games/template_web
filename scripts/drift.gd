extends TextureRect

# Slowly scrolls a tiled background. The rect is one tile larger than the view, so the wrap is seamless.
@export var drift_speed := Vector2(10, 6)

var clock := 0.0

func _process(delta: float) -> void:
	clock += delta
	var tile := texture.get_size() * scale
	position = -Vector2(fmod(clock * drift_speed.x, tile.x), fmod(clock * drift_speed.y, tile.y))
