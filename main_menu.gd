extends Control

const LANGUAGES = ["de", "en"]
const LANGUAGE_FILE = "user://language.cfg"
const Selection = preload("res://hero_selection.gd")
const VILLA = preload("res://assets/backgrounds/villa.png")
const BOARDS = preload("res://assets/ui/wegweiser.png")
const ORIGINAL = preload("res://assets/ui/holzschild.png")
# Individual sprite boundaries in the hand-drawn sheet.
const ROWS = [Rect2(0, 20, 1254, 313), Rect2(0, 334, 1254, 290),
	Rect2(0, 629, 1254, 296), Rect2(0, 931, 1254, 299)]
var selected_hero: Dictionary = {}
var selection: Selection
@onready var village: Texture2D = $Background.texture


func _ready() -> void:
	var config := ConfigFile.new()
	var language := OS.get_locale_language()
	if config.load(LANGUAGE_FILE) == OK:
		language = config.get_value("game", "language", language)
	TranslationServer.set_locale(language if language in LANGUAGES else "en")
	$Menu.draw.connect(_post)
	var buttons := [$Menu/NewGame, $Menu/Resume, $Menu/Settings, $Menu/Credits, $Menu/Quit]
	for i in buttons.size():
		_setup_board(buttons[i], i)
	$Menu/NewGame.pressed.connect(_start)
	$Menu/Resume.pressed.connect(_resume)
	$Menu/Settings.pressed.connect(_dialog.bind(true))
	$Menu/Credits.pressed.connect(_dialog.bind(false))
	$Menu/Quit.pressed.connect(get_tree().quit)
	$Menu/NewGame.grab_focus()


func _post() -> void:
	$Menu.draw_rect(Rect2(146, 152, 55, 390), Color("29150e"))
	$Menu.draw_rect(Rect2(150, 156, 47, 386), Color("69301a"))
	$Menu.draw_rect(Rect2(151, 156, 37, 386), Color("a95224"))
	for x in [154, 165, 181]:
		$Menu.draw_line(Vector2(x, 160), Vector2(x+3, 540), Color("763316"), 2)


func _setup_board(button: Button, index: int) -> void:
	var atlas := AtlasTexture.new()
	if index == 4:
		atlas.atlas = ORIGINAL
		atlas.region = Rect2(0, 127, ORIGINAL.get_width(), 467)
	else:
		atlas.atlas = BOARDS
		atlas.region = ROWS[index]
	var style := StyleBoxTexture.new()
	style.texture = atlas
	for state in ["normal", "hover", "pressed", "disabled"]:
		button.add_theme_stylebox_override(state, style)
	button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	var font := FontVariation.new()
	font.base_font = button.get_theme_default_font()
	font.variation_embolden = 1.1
	button.add_theme_font_override("font", font)
	button.add_theme_font_size_override("font_size", 22)
	for state in ["font_color", "font_hover_color", "font_focus_color", "font_pressed_color", "font_disabled_color"]:
		button.add_theme_color_override(state, Color("35190c"))
	button.size = Vector2(284, 63) if index == 0 else Vector2(256, 57)
	button.position = Vector2(46, 187) if index == 0 else Vector2(46, 194 + index * 61)
	button.pivot_offset = button.size / 2
	button.rotation_degrees = [-4.0, 0.6, -0.5, 0.7, 3.0][index]
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	var refresh := _highlight.bind(button, button.rotation_degrees)
	for event in [button.mouse_entered, button.mouse_exited, button.focus_entered,
			button.focus_exited, button.button_down, button.button_up, button.visibility_changed]:
		event.connect(refresh)
	refresh.call()


func _highlight(button: Button, angle: float) -> void:
	var active := not button.disabled and (button.is_hovered() or button.has_focus())
	button.modulate = Color("999496") if button.disabled else (Color(1.2,1.2,1.2) if active else Color.WHITE)
	var previous: Tween = button.get_meta("motion") if button.has_meta("motion") else null
	if previous:
		previous.kill()
	var tween := button.create_tween()
	button.set_meta("motion", tween)
	var zoom := 0.97 if button.button_pressed else (1.055 if active else 1.0)
	tween.tween_property(button, "scale", Vector2.ONE * zoom, 0.09)
	if button == $Menu/Quit and active:
		tween.parallel().tween_property(button, "rotation_degrees", -1.0, 0.09)
	tween.tween_property(button, "rotation_degrees", angle, 0.14)


func _start() -> void:
	if selection:
		selection.free()
	selected_hero.clear()
	selection = Selection.new()
	selection.confirmed.connect(func(hero: Dictionary): selected_hero = hero.duplicate())
	selection.closed.connect(_return_to_menu)
	$Menu/Resume.disabled = false
	$Center.add_child(selection)
	_resume()


func _resume() -> void:
	$Menu.hide()
	$Background.texture = VILLA
	$Center.show()
	selection.set_process_unhandled_input(true)
	if not selected_hero.is_empty():
		selection.back.grab_focus()
	elif selection.choice:
		selection.choice.grab_focus()
	else:
		selection.cards.get_child(0).grab_focus()


func _return_to_menu() -> void:
	selection.set_process_unhandled_input(false)
	$Center.hide()
	$Background.texture = village
	$Menu.show()
	$Menu/Resume.grab_focus()


func _dialog(settings: bool) -> void:
	var dialog := AcceptDialog.new()
	dialog.title = "SETTINGS" if settings else "CREDITS"
	if settings:
		var options := VBoxContainer.new()
		dialog.add_child(options)
		var row := HBoxContainer.new()
		options.add_child(row)
		var label := Label.new()
		label.text = "LANGUAGE"
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(label)
		var language := OptionButton.new()
		language.add_item("Deutsch")
		language.add_item("English")
		language.select(LANGUAGES.find(TranslationServer.get_locale()))
		language.item_selected.connect(_change_language)
		row.add_child(language)
		var fullscreen := CheckButton.new()
		fullscreen.text = "FULLSCREEN"
		fullscreen.button_pressed = get_window().mode == Window.MODE_FULLSCREEN
		fullscreen.toggled.connect(func(enabled: bool):
			get_window().mode = Window.MODE_FULLSCREEN if enabled else Window.MODE_WINDOWED
		)
		options.add_child(fullscreen)
	else:
		dialog.dialog_text = "CREDIT_TEXT"
	add_child(dialog)
	dialog.visibility_changed.connect(func():
		if not dialog.visible:
			dialog.queue_free()
			var origin: Button = $Menu/Settings if settings else $Menu/Credits
			origin.grab_focus()
	)
	dialog.popup_centered(Vector2i(320, 155))


func _change_language(index: int) -> void:
	TranslationServer.set_locale(LANGUAGES[index])
	var config := ConfigFile.new()
	config.set_value("game", "language", LANGUAGES[index])
	if config.save(LANGUAGE_FILE) != OK:
		push_warning("Could not save language preference.")
