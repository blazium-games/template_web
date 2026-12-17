extends Node2D

# The follow-on page. It only opens after the opener had focus, so sound may start right away.
const MUSIC_DB := -16.0

var sound_on := true

func _ready() -> void:
	var lens: Camera2D = get_node("SheetLens")
	lens.make_current()
	create_tween().tween_property($Overlay/Hud/Fade, "color:a", 0.0, 0.3)
	$Sfx.play()
	$Music.volume_db = -40.0
	$Music.play()
	create_tween().tween_property($Music, "volume_db", MUSIC_DB, 1.5)
	_patrol($Frog)

func _patrol(body: Sprite2D) -> void:
	# The frog runs between the left edge and the flag, turning at each end.
	var run := create_tween().set_loops()
	run.tween_property(body, "position:x", 900.0, 3.2).from(180.0)
	run.tween_callback(func() -> void: body.flip_h = true)
	run.tween_property(body, "position:x", 180.0, 3.2)
	run.tween_callback(func() -> void: body.flip_h = false)
