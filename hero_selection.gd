extends VBoxContainer

signal confirmed(hero: Dictionary)
signal closed

const HEROES = [
	{"id":"librarian", "title":"LIBRARIAN_NAME", "quote":"LIBRARIAN_QUOTE", "slots":[5,2,1], "color":"b39af8"},
	{"id":"weaponsmith", "title":"WEAPONSMITH_NAME", "quote":"WEAPONSMITH_QUOTE", "slots":[3,4,1], "color":"ff997a"},
	{"id":"tailor", "title":"TAILOR_NAME", "quote":"TAILOR_QUOTE", "slots":[3,3,2], "color":"72d8bb"},
	{"id":"cartographer", "title":"CARTOGRAPHER_NAME", "quote":"CARTOGRAPHER_QUOTE", "slots":[4,2,2], "color":"f8cc72"},
]
const AVATARS = {
	"librarian": preload("res://assets/avatars/bibliothekarin.png"),
	"weaponsmith": preload("res://assets/avatars/waffenschmied.png"),
	"tailor": preload("res://assets/avatars/schneiderin.png"),
	"cartographer": preload("res://assets/avatars/kartograf.png"),
}
const GOLD = Color("ffcf7a")
var cards := HBoxContainer.new()
var heading := Label.new()
var accept := Button.new()
var back := Button.new()
var choice: Button


func _ready() -> void:
	add_theme_constant_override("separation", 20)
	heading.text = "SELECT_HERO"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 34)
	heading.add_theme_color_override("font_color", GOLD)
	add_child(heading)
	cards.alignment = BoxContainer.ALIGNMENT_CENTER
	cards.add_theme_constant_override("separation", 18)
	add_child(cards)
	var pool := HEROES.duplicate()
	pool.shuffle()
	var group := ButtonGroup.new()
	for hero in pool.slice(0, 3):
		var card := Button.new()
		card.custom_minimum_size = Vector2(260, 304)
		card.toggle_mode = true
		card.button_group = group
		card.set_meta("hero", hero)
		for state in ["normal", "hover", "pressed", "hover_pressed", "focus"]:
			var style := StyleBoxFlat.new()
			style.set_corner_radius_all(16)
			style.bg_color = Color("202c44") if state == "normal" else Color("2c3b55")
			style.draw_center = state != "focus"
			style.border_color = GOLD if state.contains("pressed") else Color("526580")
			style.set_border_width_all(3 if state.contains("pressed") else 1)
			if state == "focus":
				style.set_expand_margin_all(4)
				style.border_color = Color.WHITE
			card.add_theme_stylebox_override(state, style)
		card.draw.connect(_draw_card.bind(card, hero))
		card.pressed.connect(_select.bind(card))
		cards.add_child(card)
	var actions := HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 16)
	add_child(actions)
	for button in [back, accept]:
		button.custom_minimum_size = Vector2(200, 44)
		actions.add_child(button)
	back.text = "GO_BACK"
	back.pressed.connect(closed.emit)
	accept.text = "CONFIRM_PICK"
	accept.disabled = true
	accept.pressed.connect(_confirm)
	cards.get_child(0).grab_focus()


func animate_cards(tween: Tween) -> void:
	tween.tween_callback(_prepare_cards)
	tween.tween_property(heading, "modulate:a", 1.0, 0.18)
	for i in cards.get_child_count():
		var card := cards.get_child(i) as Button
		var delay := i * 0.15
		tween.parallel().tween_property(card, "rotation", 0.0, 0.38).set_delay(delay).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(card, "scale", Vector2.ONE * 1.05, 0.33).set_delay(delay).set_trans(Tween.TRANS_SINE)
		tween.parallel().tween_property(card, "scale", Vector2.ONE, 0.1).set_delay(delay + 0.33).from(Vector2.ONE * 1.05)
	for button in [back, accept]:
		tween.parallel().tween_property(button, "modulate:a", 1.0, 0.14).set_delay(0.59)


func _prepare_cards() -> void:
	for control in [heading, back, accept]:
		control.modulate.a = 0.0
	for card in cards.get_children():
		card.pivot_offset = card.size * 0.5
		card.scale = Vector2.ZERO
		card.rotation = TAU if card.get_index() % 2 else -TAU
	modulate.a = 1.0


func finish_cards() -> void:
	for control in [self, heading, back, accept]:
		control.modulate.a = 1.0
	for card in cards.get_children():
		card.scale = Vector2.ONE
		card.rotation = 0.0


func _select(card: Button) -> void:
	choice = card
	accept.disabled = false


func _confirm() -> void:
	confirmed.emit(choice.get_meta("hero"))


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		closed.emit()


func _line(card: Button, value: String, y: int, size_px: int, color: Color) -> void:
	card.draw_string(card.get_theme_default_font(), Vector2(0,y), value,
		HORIZONTAL_ALIGNMENT_CENTER, 260, size_px, color)


func _draw_card(card: Button, hero: Dictionary) -> void:
	var accent := Color(hero.color)
	card.draw_texture_rect(AVATARS[hero.id], Rect2(56, 10, 148, 148), false)
	_line(card, tr(hero.title), 183, 23, accent)
	_line(card, tr(hero.quote), 211, 16, Color.WHITE)
	card.draw_line(Vector2(22,231), Vector2(238,231), Color("526580"))
	var labels := [tr("SLOT_ACTIVE"), tr("SLOT_PASSIVE"), tr("SLOT_FLEX")]
	for i in 3:
		card.draw_string(card.get_theme_default_font(), Vector2(23+i*71,255),
			labels[i], HORIZONTAL_ALIGNMENT_CENTER, 71, 15, Color("c2d1e8"))
		card.draw_string(card.get_theme_default_font(), Vector2(23+i*71,283),
			str(hero.slots[i]), HORIZONTAL_ALIGNMENT_CENTER, 71, 20, Color.WHITE)
