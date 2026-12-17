extends Node2D

const Rules = preload("res://scripts/rules.gd")
const FOCUS_ON := Color("6ee07a")
const FOCUS_OFF := Color("ff6b6b")
const MUSIC_DB := -16.0

var rules = Rules.new()
# Like a browser, nothing makes sound until the page has focus.
var sound_on := false
var shown_focus := false
var leaving := false

func _ready() -> void:
	var lens: Camera2D = get_node("SheetLens")
	lens.make_current()
	_paint_focus(false)
	_pulse_prompt()
	_bob($Apples)

func _process(_delta: float) -> void:
	# Rules are the source of truth, so an MCP reset_web also brings the veil back.
	if rules.focused != shown_focus:
		_show_focus(rules.focused)

func _unhandled_input(event: InputEvent) -> void:
	if leaving or not event.is_action_pressed("primary"):
		return
	if not rules.page_ready(rules.focused):
		rules.take_focus()
		_notice("Rejected: the page had no focus.\nThat press only gave it focus. Press again to open.")
		return
	if rules.may_page():
		_go("res://scenes/page.tscn")

func _show_focus(on: bool) -> void:
	shown_focus = on
	sound_on = on
	_paint_focus(on)
	var veil: Control = $Overlay/Hud/FocusVeil
	var fade := create_tween()
	fade.tween_property(veil, "modulate:a", 0.0 if on else 1.0, 0.35)
	if not on:
		$Music.stop()
		_notice("Click or press F to give the page focus.")
		return
	$Sfx.play()
	$Music.volume_db = -40.0
	$Music.play()
	create_tween().tween_property($Music, "volume_db", MUSIC_DB, 1.5)
	_pop($PageMark)
	_hop($Frog)

func _paint_focus(on: bool) -> void:
	$Overlay/Hud/FocusPill/Dot.color = FOCUS_ON if on else FOCUS_OFF
	$Overlay/Hud/FocusPill/State.text = "FOCUSED" if on else "NO FOCUS"

func _notice(text: String) -> void:
	var line: Label = $PageMark/Notice
	line.text = text
	line.modulate.a = 0.0
	create_tween().tween_property(line, "modulate:a", 1.0, 0.25)

func _pulse_prompt() -> void:
	var prompt: Control = $Overlay/Hud/FocusVeil/Prompt
	var pulse := create_tween().set_loops()
	pulse.tween_property(prompt, "modulate:a", 0.45, 0.7)
	pulse.tween_property(prompt, "modulate:a", 1.0, 0.7)

func _pop(card: Control) -> void:
	card.pivot_offset = card.size / 2.0
	var pop := create_tween()
	pop.tween_property(card, "scale", Vector2(1.04, 1.04), 0.1)
	pop.tween_property(card, "scale", Vector2.ONE, 0.18)

func _hop(body: Node2D) -> void:
	var ground := body.position.y
	var hop := create_tween()
	hop.tween_property(body, "position:y", ground - 60.0, 0.18).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	hop.tween_property(body, "position:y", ground, 0.22).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)

func _bob(group: Node2D) -> void:
	var rise := create_tween().set_loops()
	rise.tween_property(group, "position:y", group.position.y - 10.0, 0.9).set_trans(Tween.TRANS_SINE)
	rise.tween_property(group, "position:y", group.position.y, 0.9).set_trans(Tween.TRANS_SINE)

func _go(next_path: String) -> void:
	leaving = true
	var fade := create_tween()
	fade.tween_property($Overlay/Hud/Fade, "color:a", 1.0, 0.2)
	fade.tween_callback(get_tree().change_scene_to_file.bind(next_path))
