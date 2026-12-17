extends Node

# Scripted demo for the preview video. It is not part of the game.
# Run: blazium --path . res://tools/capture/capture.tscn --write-movie out.avi --fixed-fps 30 --quit-after 450
# It opens the real opener, clicks once (focus), presses F (page), and pauses.
# Each step prints PASS or FAIL so the run doubles as a smoke test.
# Events go straight to the root viewport, and real mouse or key events are dropped, so every run repeats.
# Set DEMO_NO_CAPTIONS=1 to hide the captions and the text cards (clean frames for the header image).

const OPENER := "res://scenes/opener.tscn"

var frame := 0
var fails := 0
var note: Label
var pushing := false

func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 10
	add_child(layer)
	note = Label.new()
	note.theme = load("res://scenes/web_theme.tres")
	note.position = Vector2(40, 634)
	note.size = Vector2(800, 80)
	note.add_theme_color_override("font_shadow_color", Color("231c37"))
	note.add_theme_constant_override("shadow_offset_x", 2)
	note.add_theme_constant_override("shadow_offset_y", 2)
	note.visible = OS.get_environment("DEMO_NO_CAPTIONS") != "1"
	layer.add_child(note)
	var opener: Node = load(OPENER).instantiate()
	get_tree().root.add_child.call_deferred(opener)
	_set_current.call_deferred(opener)

func _input(event: InputEvent) -> void:
	if pushing:
		return
	if event is InputEventMouse or event is InputEventKey:
		get_viewport().set_input_as_handled()

func _set_current(scene: Node) -> void:
	get_tree().current_scene = scene

func _process(_delta: float) -> void:
	frame += 1
	if not note.visible:
		_hide_cards()
	match frame:
		30:
			_say("Opener. The page has no focus yet.")
			_check(not _rules().focused, "starts without focus")
			_check(not _rules().may_page(), "page_ready rejects the page")
			_check(not _opener().get_node("Music").playing, "no sound before focus")
		75:
			_say("Click. The first primary only takes focus.")
			_click(Vector2(280, 180))
		90:
			_check(_rules() != null and _rules().focused, "click gave focus")
			_check(_scene_name() == "Opener", "page did not open on the first primary")
			_check(_opener().get_node("Music").playing, "music started after focus")
			_check(_opener().get_node("Overlay/Hud/FocusPill/State").text == "FOCUSED", "focus pill shows FOCUSED")
			_say("Focused. The first primary did not open the page.\nNext primary opens it.")
		165:
			_say("F. Focus is set, so the page opens.")
			_press_primary()
		180:
			_check(_scene_name() == "Follow", "page.tscn opened after focus")
			_say("scenes/page.tscn is open.")
		255:
			_say("Esc pauses (BootGuard).")
			_tap_halt()
		270:
			_check(get_tree().paused, "Esc paused the tree")
		330:
			_tap_halt()
		345:
			_check(not get_tree().paused, "Esc resumed the tree")
			_say("Resumed. Swap in your own page here.")
		420:
			print("DEMO %s fails=%d" % ["PASS" if fails == 0 else "FAIL", fails])

func _opener() -> Node:
	return get_tree().root.get_node_or_null("Opener")

func _rules() -> Object:
	var opener := _opener()
	if opener == null:
		return null
	return opener.rules

func _scene_name() -> String:
	var scene := get_tree().current_scene
	return scene.name if scene else ""

func _click(at: Vector2) -> void:
	for down in [true, false]:
		var click := InputEventMouseButton.new()
		click.button_index = MOUSE_BUTTON_LEFT
		click.pressed = down
		click.position = at
		click.global_position = at
		_push(click)

func _press_primary() -> void:
	for down in [true, false]:
		var key := InputEventKey.new()
		key.physical_keycode = KEY_F
		key.pressed = down
		_push(key)

func _tap_halt() -> void:
	for down in [true, false]:
		var key := InputEventKey.new()
		key.physical_keycode = KEY_ESCAPE
		key.pressed = down
		_push(key)

func _hide_cards() -> void:
	var scene := get_tree().current_scene
	for card in ["PageMark", "FocusedPage"]:
		if scene != null and scene.has_node(card):
			scene.get_node(card).visible = false

func _push(event: InputEvent) -> void:
	pushing = true
	get_tree().root.push_input(event)
	pushing = false

func _say(text: String) -> void:
	note.text = text
	print("DEMO: ", text.replace("\n", " "))

func _check(ok: bool, what: String) -> void:
	if not ok:
		fails += 1
	print("DEMO %s: %s" % ["PASS" if ok else "FAIL", what])
