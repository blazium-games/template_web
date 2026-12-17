extends CanvasLayer

# Shows "Paused" while BootGuard holds the tree. Ticks only once the scene may make sound.

var was_paused := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

func _process(_delta: float) -> void:
	var paused := get_tree().paused
	if paused == was_paused:
		return
	was_paused = paused
	visible = paused
	if owner != null and owner.get("sound_on"):
		$Tick.play()
