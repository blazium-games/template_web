extends AutoworkTest

const Rules = preload("res://scripts/rules.gd")

func test_page_ready() -> void:
	var rules = Rules.new()
	assert_false(rules.page_ready(false), "no focus")
	assert_false(rules.may_page(), "page waits")
	rules.take_focus()
	assert_true(rules.page_ready(true), "focused")
	assert_true(rules.may_page(), "page opens")
	assert_true(load("res://scenes/page.tscn") != null, "page loads")

func test_lens_and_clicks() -> void:
	for path in ["res://scenes/opener.tscn", "res://scenes/page.tscn"]:
		var scene: Node = load(path).instantiate()
		var lens: Camera2D = scene.get_node("SheetLens")
		assert_eq(lens.anchor_mode, Camera2D.ANCHOR_MODE_FIXED_TOP_LEFT, "%s lens starts at the top left" % path)
		for child in scene.get_children():
			if child is Control:
				assert_eq(child.mouse_filter, Control.MOUSE_FILTER_IGNORE, "%s lets clicks reach primary" % child.name)
		scene.free()

func test_sound_waits_for_focus() -> void:
	var scene: Node = load("res://scenes/opener.tscn").instantiate()
	var music: AudioStreamPlayer = scene.get_node("Music")
	assert_false(music.autoplay, "music waits for focus")
	assert_false(scene.get_node("Sfx").autoplay, "sfx waits for focus")
	assert_false(scene.sound_on, "no sound before focus")
	for node in scene.find_children("*", "Control", true, false):
		assert_eq(node.mouse_filter, Control.MOUSE_FILTER_IGNORE, "%s lets clicks reach primary" % node.name)
	scene.free()
