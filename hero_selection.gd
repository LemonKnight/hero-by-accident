extends VBoxContainer

signal confirmed(hero: Dictionary)
signal closed

const HEROES = [
	{"id":"mage", "title":"MAGE_NAME", "quote":"MAGE_QUOTE", "slots":[5,2,1], "color":"b39af8"},
	{"id":"barbarian", "title":"BARBARIAN_NAME", "quote":"BARBARIAN_QUOTE", "slots":[3,4,1], "color":"ff997a"},
	{"id":"archer", "title":"ARCHER_NAME", "quote":"ARCHER_QUOTE", "slots":[4,2,2], "color":"72d8bb"},
	{"id":"explorer", "title":"EXPLORER_NAME", "quote":"EXPLORER_QUOTE", "slots":[3,2,3], "color":"f8cc72"},
]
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


func _select(card: Button) -> void:
	choice = card
	accept.disabled = false


func _confirm() -> void:
	for card in cards.get_children():
		card.visible = card == choice
	choice.disabled = true
	choice.add_theme_stylebox_override("disabled", choice.get_theme_stylebox("pressed"))
	heading.text = "YOUR_PICK"
	accept.hide()
	back.text = "TO_MENU"
	back.grab_focus()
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
	_portrait(card, hero.id, accent)
	_line(card, tr(hero.title), 183, 23, accent)
	_line(card, tr(hero.quote), 211, 16, Color.WHITE)
	card.draw_line(Vector2(22,231), Vector2(238,231), Color("526580"))
	var labels := [tr("SLOT_ACTIVE"), tr("SLOT_PASSIVE"), tr("SLOT_FLEX")]
	for i in 3:
		card.draw_string(card.get_theme_default_font(), Vector2(23+i*71,255),
			labels[i], HORIZONTAL_ALIGNMENT_CENTER, 71, 15, Color("c2d1e8"))
		card.draw_string(card.get_theme_default_font(), Vector2(23+i*71,283),
			str(hero.slots[i]), HORIZONTAL_ALIGNMENT_CENTER, 71, 20, Color.WHITE)


# Simple placeholder portraits, drawn at the card's native resolution.
func _portrait(c: Button, id: String, accent: Color) -> void:
	var ink := Color("111522")
	var skin := Color("ffcf9c")
	c.draw_circle(Vector2(130,87), 65, accent.darkened(0.48))
	c.draw_circle(Vector2(130,96), 49, ink)
	c.draw_circle(Vector2(130,96), 44, skin)
	match id:
		"mage":
			c.draw_colored_polygon(PackedVector2Array([Vector2(79,71), Vector2(120,14),
				Vector2(171,29), Vector2(145,34), Vector2(178,71)]), accent)
			c.draw_line(Vector2(65,71),Vector2(192,71),accent,10)
			c.draw_circle(Vector2(131,126),21,Color("ede6de"))
		"barbarian":
			for x in [87,173]:
				c.draw_line(Vector2(x,71),Vector2(x+(x-130)*0.4,32),Color.ANTIQUE_WHITE,15)
			c.draw_arc(Vector2(130,90),40,PI,TAU,32,accent,20,true)
			# Kurt rides on the helmet.
			c.draw_line(Vector2(116,41), Vector2(151,41), Color("bddc85"), 8)
			c.draw_circle(Vector2(129,31), 13, ink)
			c.draw_circle(Vector2(129,31), 11, Color("f5bd68"))
			c.draw_arc(Vector2(129,31), 6, 0, 5, 16, ink, 2, true)
			for tip in [Vector2(146,25), Vector2(156,27)]:
				c.draw_line(Vector2(149,41), tip, Color("bddc85"), 3)
				c.draw_circle(tip, 4, Color.WHITE)
				c.draw_circle(tip, 2, ink)
		"archer":
			c.draw_arc(Vector2(130,94),48,PI-0.6,TAU+0.6,32,accent,13,true)
			# Letter tucked into the cloak.
			c.draw_rect(Rect2(151,120,40,27), ink)
			c.draw_rect(Rect2(153,122,36,23), Color.ANTIQUE_WHITE)
			c.draw_polyline(PackedVector2Array([Vector2(153,122), Vector2(171,135),
				Vector2(189,122)]), ink, 2)
			c.draw_circle(Vector2(171,135), 5, Color("bd4242"))
		"explorer":
			c.draw_rect(Rect2(93,39,74,34),accent)
			c.draw_line(Vector2(66,72),Vector2(194,72),accent,10)
			c.draw_line(Vector2(94,60),Vector2(166,60),ink,7)
	for x in [108,152]:
		var eye := Vector2(x,96)
		c.draw_circle(eye,14,ink)
		c.draw_circle(eye,11,Color.WHITE)
		var gaze := Vector2(1,-5) if id == "barbarian" else Vector2(3,2)
		c.draw_circle(eye+gaze,6,ink)
		if id == "mage":
			c.draw_rect(Rect2(x-14,81,28,15),skin)
			c.draw_line(eye-Vector2(15,0),eye+Vector2(15,0),ink,4)
	if id == "barbarian":
		c.draw_arc(Vector2(130,114),12,0.3,PI-0.3,16,ink,4,true)
	else:
		c.draw_line(Vector2(121,123),Vector2(139,118 if id == "explorer" else 123),ink,4)
