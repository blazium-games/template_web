extends Sprite2D

# Plays a one-row sprite sheet (hframes) on a loop. Used for the pixel art.
@export var fps := 14.0

var clock := 0.0

func _process(delta: float) -> void:
	clock += delta
	frame = int(clock * fps) % hframes
