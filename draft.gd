extends Control

signal closed
const State = preload("res://draft_state.gd")
const SLOT_NAMES := ["SLOT_ACTIVE", "SLOT_PASSIVE", "SLOT_FLEX"]
var state: State
var player: State.Seat
var study := Button.new()
var planned := 0
var recent := []
var choosing := false
var stats := Label.new()

const Selection = preload("res://hero_selection.gd")
const ICONS = preload("res://assets/ui/draft_icons.png")
const GOLD = Color("ffcf7a")
const Rarity = State.Rarity
const FRAME_COLORS = {
	Rarity.COMMON: Color("9695a1"),
	Rarity.RARE: Color("389eff"),
	Rarity.EPIC: Color("c070ff"),
	Rarity.LEGENDARY: Color("ffbf43"),
}
const STEPS := [3, 2, 2, 1]
const PICKS_PER_PHASE := [2, 1, 1, 1, 1]


const RARITIES = {
	"BOLT": Rarity.RARE, "HAMMER": Rarity.RARE, "VENOM": Rarity.RARE,
	"FEATHER": Rarity.RARE, "HEART": Rarity.RARE, "WAVE": Rarity.RARE,
	"SUN": Rarity.EPIC, "MOON": Rarity.EPIC, "EYE": Rarity.EPIC, "ROSE": Rarity.EPIC,
}
# Atlas order, with sample cooldowns in seconds. Zero denotes a passive ability.
const CARDS = {
	"FIREBALL": 4,
	"FROST": 3,
	"SHIELD": 0,
	"LEAF": 0,
	"BOLT": 5,
	"VENOM": 6,
	"SLASH": 4,
	"FEATHER": 0,
	"WAVE": 7,
	"HEART": 0,
	"SUN": 8,
	"MOON": 0,
	"ARROW": 3,
	"HAMMER": 0,
	"EYE": 0,
	"ROSE": 0,
}

# Provisional affiliations for the sample cards, grouped by synergy.
const DISCIPLINES = {
	"MELEE": ["SHIELD", "SLASH", "HAMMER"],
	"ASSASSIN": ["VENOM", "MOON"],
	"RANGED": ["BOLT", "ARROW", "EYE"],
	"FIRE": ["FIREBALL", "HAMMER"],
	"WATER": ["FROST", "WAVE"],
	"BUFF": ["LEAF", "FEATHER", "HEART", "SUN"],
	"DEBUFF": ["FROST", "VENOM", "ROSE"],
}
const ORIGINS = {
	"NATURE": ["LEAF", "VENOM", "FEATHER", "ARROW", "ROSE"],
	"ARCANE": ["FIREBALL", "FROST", "BOLT", "WAVE", "SUN", "MOON", "EYE"],
	"CRAFT": ["SHIELD", "SLASH", "HEART", "HAMMER"],
}

var final_round := STEPS.size() * PICKS_PER_PHASE.size() + 1
var battle := 1
var step := 0
var taken_count := 0
var showing_battle := false
var phase: int:
	get: return floori(float(battle - 1) / STEPS.size())
var steps_this_round: int:
	get: return STEPS[(battle - 1) % STEPS.size()]
var pick_limit: int:
	get: return PICKS_PER_PHASE[phase]

var hero: Dictionary
var owned: Array[State.DeckCard]
var info := Button.new()
var summary := Panel.new()
var picks: Array[Button] = []
var grid := GridContainer.new()
var collection := Control.new()
var deck_scroll := ScrollContainer.new()
var deck_count := Label.new()
var pinned_key := ""
var hovered: Button
var heading := Label.new()
var progress := Label.new()
var artwork := TextureRect.new()
var preview_frame := Panel.new()
var title := Label.new()
var kind := Label.new()
var effect := Label.new()
var cooldown := Label.new()
var confirm := Button.new()
var back := Button.new()
var opponents := Button.new()


func _ready() -> void:
	state = State.new(CARDS.keys(), RARITIES, Selection.HEROES, hero)
	player = state.seats[0]
	owned = player.owned
	custom_minimum_size = Vector2(960, 540)
	_panel(Rect2(20, 12, 258, 160))
	_panel(Rect2(288, 12, 184, 160))
	_panel(Rect2(482, 12, 458, 160))
	var portrait := TextureRect.new()
	portrait.texture = Selection.AVATARS[hero.id]
	_place(portrait, Rect2(27, 38, 112, 112))
	_label(Label.new(), hero.title, Rect2(125, 25, 148, 26), 17, Color(hero.color))
	for i in 3:
		var key := ["SLOT_ACTIVE", "SLOT_PASSIVE", "SLOT_FLEX"][i] as String
		var field := _label(Label.new(), key, Rect2(148, 63+i*28, 90, 22), 15)
		field.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		_label(Label.new(), str(hero.slots[i]), Rect2(235, 63+i*28, 28, 22), 16, GOLD)
	_label(Label.new(), "DRAFT_COLLECTION", Rect2(292, 19, 176, 28), 16, GOLD)
	deck_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	deck_scroll.follow_focus = true
	_place(deck_scroll, Rect2(298, 49, 164, 90))
	deck_scroll.add_child(collection)
	collection.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_label(deck_count, "0", Rect2(298, 139, 164, 23), 15, GOLD)
	_setup_info()
	_place(preview_frame, Rect2(490, 20, 144, 144))
	_place(artwork, Rect2(494, 24, 136, 136))
	_label(title, "", Rect2(642, 22, 286, 28), 20, GOLD)
	_label(effect, "", Rect2(646, 52, 278, 76), 15)
	effect.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_label(kind, "", Rect2(646, 132, 100, 26), 15, GOLD)
	kind.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_label(cooldown, "", Rect2(746, 132, 178, 26), 15, GOLD)
	cooldown.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_label(heading, "DRAFT_PICK", Rect2(210, 186, 540, 38), 23, GOLD)
	var play_area := CenterContainer.new()
	_place(play_area, Rect2(0, 238, 960, 208))
	grid.columns = 8
	grid.add_theme_constant_override("h_separation", 14)
	grid.add_theme_constant_override("v_separation", 14)
	play_area.add_child(grid)
	_label(progress, "", Rect2(350, 477, 260, 42), 17, GOLD)
	_place(back, Rect2(20, 477, 184, 42))
	back.text = "TO_MENU"
	back.pressed.connect(closed.emit)
	_place(opponents, Rect2(216, 477, 126, 42))
	opponents.text = "OPPONENTS"
	opponents.pressed.connect(_details.bind(true))
	_label(stats, "", Rect2(20, 183, 210, 42), 16, GOLD)
	_place(study, Rect2(710, 183, 230, 42))
	study.pressed.connect(_study)
	_place(confirm, Rect2(652, 477, 288, 42))
	confirm.pressed.connect(_confirm)
	_deal()


func _setup_info() -> void:
	info.text = "i"
	info.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	info.pressed.connect(_details.bind(false))
	info.add_theme_font_size_override("font_size", 15)
	info.add_theme_color_override("font_color", GOLD)
	for state in ["normal", "hover", "pressed", "focus"]:
		var style := _style(Color("242138") if state == "normal" else Color("664626"), GOLD)
		style.set_corner_radius_all(12)
		info.add_theme_stylebox_override(state, style)
	_place(info, Rect2(439, 138, 24, 24))
	summary.add_theme_stylebox_override("panel", _style(Color("171829"), GOLD))
	summary.mouse_filter = MOUSE_FILTER_IGNORE
	summary.z_index = 5
	_place(summary, Rect2(482, 12, 458, 430))
	summary.hide()
	summary.draw.connect(_draw_summary)
	info.mouse_entered.connect(_show_summary)
	info.mouse_exited.connect(summary.hide)
	info.focus_entered.connect(_show_summary)
	info.focus_exited.connect(summary.hide)
	visibility_changed.connect(summary.hide)


func _show_summary() -> void:
	summary.show()
	summary.queue_redraw()


func _counts(keys: Array) -> Array:
	var counts := [0, 0, 0, 0, 0]
	for card in owned:
		if card.key in keys:
			counts[card.stars - 1] += 1
			counts[3 if CARDS[card.key] > 0 else 4] += 1
	return counts


func _summary_row(y: int, caption: String, values: Array, color: Color) -> void:
	var font := get_theme_default_font()
	summary.draw_string(font, Vector2(16, y), caption, HORIZONTAL_ALIGNMENT_LEFT, 126, 14, color)
	for i in values.size():
		summary.draw_string(font, Vector2(144 + 60*i, y), str(values[i]),
			HORIZONTAL_ALIGNMENT_CENTER, 60, 14, color)


func _draw_summary() -> void:
	var headers := ["1 ★", "2 ★", "3 ★", tr("SLOT_ACTIVE"), tr("SLOT_PASSIVE")]
	var y := 26
	for section in ["DISCIPLINE", "ORIGIN"]:
		var groups: Dictionary = DISCIPLINES if section == "DISCIPLINE" else ORIGINS
		_summary_row(y, tr("DECK_" + section), headers, GOLD)
		for group in groups:
			y += 24
			var counts := _counts(groups[group])
			var color := Color.WHITE if counts[3] + counts[4] else Color("9493a5")
			_summary_row(y, tr("DECK_" + group), counts, color)
		y += 36
	summary.draw_line(Vector2(15, y-23), Vector2(443, y-23), Color("926f46"))
	_summary_row(y, tr("DECK_TOTAL"), _counts(CARDS.keys()), GOLD)
	for i in player.supports.size():
		var support: Dictionary = player.supports[i]
		summary.draw_string(get_theme_default_font(), Vector2(16 + 219 * (i % 2), 362 + 21 * floori(i / 2.0)),
			_support_caption(support, support.slot), HORIZONTAL_ALIGNMENT_LEFT, 215, 13, Color.WHITE)
	summary.draw_string(get_theme_default_font(), Vector2(12, 412), tr("DECK_CLICK"),
		HORIZONTAL_ALIGNMENT_CENTER, 434, 14, GOLD)


func _place(node: Control, rect: Rect2) -> Control:
	add_child(node)
	node.position = rect.position
	if node is TextureRect:
		node.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	node.size = rect.size
	return node


func _label(node: Label, value: String, rect: Rect2, font_size: int, color := Color.WHITE) -> Label:
	node.text = value
	node.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	node.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	node.add_theme_font_size_override("font_size", font_size)
	node.add_theme_color_override("font_color", color)
	_place(node, rect)
	return node


func _style(fill: Color, rim: Color, width := 1) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.set_corner_radius_all(8)
	style.set_border_width_all(width)
	style.border_color = rim
	style.shadow_size = 3
	style.shadow_color = Color("00000080")
	return style


func _panel(rect: Rect2) -> void:
	var panel := Panel.new()
	var style := _style(Color("171829", 0.85), Color("aa794b", 0.65))
	style.shadow_size = 2
	style.shadow_color = Color(0, 0, 0, 0.3)
	panel.add_theme_stylebox_override("panel", style)
	_place(panel, rect)


func _icon(key: String) -> AtlasTexture:
	var index := CARDS.keys().find(key)
	var cell := ICONS.get_size() / 4.0
	var atlas := AtlasTexture.new()
	atlas.atlas = ICONS
	atlas.region = Rect2(Vector2(index % 4, floori(index / 4.0)) * cell, cell).grow(-3)
	return atlas


func _card(key: String, small: bool, taken := false) -> Button:
	var button := Button.new()
	button.set_meta("key", key)
	button.custom_minimum_size = Vector2(54, 66) if small else Vector2(91, 97)
	button.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	var rarity: int = RARITIES.get(key, Rarity.COMMON)
	var rim: Color = FRAME_COLORS[rarity]
	var width := 1 if rarity == Rarity.COMMON else 3
	button.add_theme_stylebox_override("normal", _style(Color("211d2b"), rim, width))
	button.add_theme_stylebox_override("hover", _style(Color("38304a"), rim, width))
	var selected := _style(Color("67411d"), rim, width)
	selected.shadow_color = GOLD
	selected.shadow_size = 5
	var focus := _style(Color.TRANSPARENT, Color.WHITE, 1)
	focus.set_expand_margin_all(2)
	focus.shadow_size = 0
	button.add_theme_stylebox_override("focus", focus)
	for state in ["pressed", "hover_pressed"]:
		button.add_theme_stylebox_override(state, selected)
	var art := TextureRect.new()
	art.mouse_filter = MOUSE_FILTER_IGNORE
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.texture = _icon(key)
	art.position = Vector2(4, 4)
	art.size = Vector2(46, 58) if small else Vector2(83, 67)
	button.add_child(art)
	if not small:
		if taken:
			art.draw.connect(_draw_cross.bind(art))
			button.mouse_default_cursor_shape = CURSOR_ARROW
			button.add_theme_stylebox_override("hover", button.get_theme_stylebox("normal"))
		elif not showing_battle:
			button.toggle_mode = true
			button.toggled.connect(_toggle.bind(button))
			art.draw.connect(_draw_selection.bind(art, button))
			button.toggled.connect(func(_pressed: bool): art.queue_redraw())
		button.text = "CARD_" + key
		button.add_theme_font_size_override("font_size", 13)
		button.add_theme_constant_override("outline_size", 2)
		for state in ["normal", "hover", "pressed", "hover_pressed"]:
			var frame := button.get_theme_stylebox(state)
			frame.content_margin_top = 68
			frame.content_margin_left = 2
			frame.content_margin_right = 2
	button.mouse_entered.connect(_hover.bind(button))
	button.mouse_exited.connect(_leave.bind(button))
	button.pressed.connect(_pin.bind(key))
	return button


func _layout_deck() -> void:
	var count := collection.get_child_count()
	deck_count.text = str(count)
	var width := 54.0
	var stride := clampf((deck_scroll.size.x - width) / maxi(1, count - 1), 20, 38)
	var span := width + stride * (count - 1)
	collection.custom_minimum_size = Vector2(span, 72)
	var start := maxf(0, (deck_scroll.size.x - span) / 2)
	for i in count:
		var card := collection.get_child(i) as Button
		card.size = card.custom_minimum_size
		card.position = Vector2(roundf(start + stride * i), 3)
	# Wait for the container to update its scroll range after adding cards.
	await deck_scroll.sort_children
	deck_scroll.scroll_horizontal = int(span)


func _highlight_card(button: Button, active: bool) -> void:
	button.z_index = 1 if active else 0
	if button.get_parent() != grid:
		return
	button.pivot_offset = button.size * 0.5
	var previous: Tween = button.get_meta("zoom") if button.has_meta("zoom") else null
	if previous:
		previous.kill()
	var tween := button.create_tween()
	button.set_meta("zoom", tween)
	var target := Vector2.ONE * (1.08 if active else 1.0)
	tween.tween_property(button, "scale", target, 0.12).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


func _hover(button: Button) -> void:
	if hovered:
		_highlight_card(hovered, false)
	hovered = button
	_highlight_card(button, true)
	_preview(button.get_meta("key"))


func _leave(button: Button) -> void:
	if hovered == button:
		hovered = null
		_highlight_card(button, false)
		if not pinned_key.is_empty():
			_preview(pinned_key)


func _pin(key: String) -> void:
	pinned_key = key
	_preview(hovered.get_meta("key") if hovered else pinned_key)


func _draw_cross(art: TextureRect) -> void:
	art.draw_rect(Rect2(Vector2.ZERO, art.size), Color("100c2055"))
	var lines := PackedVector2Array([Vector2(12, 6), art.size - Vector2(12, 6),
		Vector2(12, art.size.y - 6), Vector2(art.size.x - 12, 6)])
	art.draw_multiline(lines, Color("260e16"), 8.0, true)
	art.draw_multiline(lines, Color("ff5348"), 5.0, true)


func _draw_selection(art: TextureRect, button: Button) -> void:
	if button.button_pressed:
		art.draw_circle(Vector2(12, 12), 10, GOLD)
		art.draw_polyline(PackedVector2Array([Vector2(7, 12), Vector2(11, 16),
			Vector2(17, 8)]), Color("241931"), 2.5, true)


func _preview(key: String) -> void:
	artwork.texture = _icon(key)
	var rarity: int = RARITIES.get(key, Rarity.COMMON)
	preview_frame.add_theme_stylebox_override("panel", _style(Color("211d2b"),
		FRAME_COLORS[rarity], 1 if rarity == Rarity.COMMON else 3))
	title.text = "CARD_" + key
	effect.text = "EFFECT_" + key
	var seconds: int = CARDS[key]
	kind.text = "SLOT_ACTIVE" if seconds else "SLOT_PASSIVE"
	cooldown.text = tr("DRAFT_COOLDOWN") % seconds if seconds else ""


func _deal() -> void:
	var pack := state.packs[0]
	taken_count = pack.taken.size()
	for key in pack.taken:
		grid.add_child(_card(key, false, true))
	for key in pack.available:
		grid.add_child(_card(key, false))
	study.show()
	_update_count()


func _study() -> void:
	planned = (planned + 1) % (pick_limit + 1)
	while picks.size() + planned > pick_limit:
		picks.front().button_pressed = false
	_update_count()


func _toggle(enabled: bool, button: Button) -> void:
	if enabled:
		if planned + picks.size() == pick_limit and planned:
			planned -= 1
		elif picks.size() == pick_limit:
			var previous: Button = picks.pop_front()
			previous.button_pressed = false
		picks.append(button)
	else:
		picks.erase(button)
	_update_count()


func _update_count() -> void:
	progress.text = tr("DRAFT_ROUND") % [phase + 1, battle, step + 1, steps_this_round]
	heading.text = tr("DRAFT_CHOICES") % [picks.size(), planned]
	var gain := 0
	for i in planned:
		gain += player.reward(i)
	study.text = tr("STUDY") % player.reward(planned) if planned < pick_limit else tr("RESET_STUDY")
	stats.text = "Lv. %d   ·   %d XP  (+%d)" % [1 + player.supports.size(), player.xp, gain]
	confirm.text = "%s  (%d/%d)" % [tr("CONFIRM_PICK"), picks.size() + planned, pick_limit]
	confirm.disabled = picks.size() + planned != pick_limit


func _clear_grid() -> void:
	if hovered:
		_leave(hovered)
	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()


func _confirm() -> void:
	if choosing:
		return
	if showing_battle:
		if battle == final_round:
			closed.emit()
			return
		state.finish_battle()
		battle += 1
		recent.clear()
		_clear_grid()
		if battle == final_round:
			_show_battle()
			return
		showing_battle = false
		step = 0
		if (battle - 1) % STEPS.size() == 0:
			state.open_phase(phase)
		_deal()
		resume()
		return

	if picks.size() + planned != pick_limit:
		return
	var keys := []
	for button in picks:
		keys.append(button.get_meta("key"))
	recent.append_array(keys)
	for i in planned:
		keys.append("")
	state.play(keys, pick_limit)
	_refresh_collection()
	picks.clear()
	planned = 0
	step += 1
	_clear_grid()
	if step == steps_this_round:
		_show_battle()
	else:
		_deal()
		resume()


func _refresh_collection() -> void:
	for child in collection.get_children():
		collection.remove_child(child)
		child.queue_free()
	for card in owned:
		var button := _card(card.key, true)
		collection.add_child(button)
		if card.stars > 1:
			var stars := Label.new()
			stars.text = "★".repeat(card.stars)
			stars.add_theme_color_override("font_color", GOLD)
			stars.add_theme_constant_override("outline_size", 4)
			button.add_child(stars)
	_layout_deck()


func _show_battle() -> void:
	study.hide()
	state.run_bots()
	choosing = not state.pending.is_empty()
	stats.text = "Lv. %d   ·   %d XP" % [1 + player.supports.size() + int(choosing), player.xp]
	confirm.disabled = choosing
	if choosing:
		var tier: int = state.pending.front().tier
		heading.text = tr("SUPPORT_PICK") % State.TIERS[tier]
		progress.text = "SUPPORT_HINT"
		confirm.hide()
		for i in SLOT_NAMES.size():
			var count: int = state.stock[tier].count(i)
			if count:
				var button := Button.new()
				button.text = "%s × %d" % [tr(SLOT_NAMES[i]), count]
				button.custom_minimum_size = Vector2(180, 64)
				button.pressed.connect(_choose.bind(i))
				grid.add_child(button)
	else:
		showing_battle = true
		confirm.show()
		confirm.text = "TO_MENU" if battle == final_round else "DRAFT_SKIP"
		for key in recent:
			grid.add_child(_card(key, false))
		progress.text = "DRAFT_DONE"
	resume()


func _choose(kind_id: int) -> void:
	state.take_support(kind_id)
	_clear_grid()
	_show_battle()


func resume() -> void:
	if choosing:
		grid.get_child(0).grab_focus()
		return
	if showing_battle:
		heading.text = tr("DRAFT_FINAL" if battle == final_round else "DRAFT_READY") % battle
		confirm.grab_focus()
		return
	_update_count()
	var first := grid.get_child(taken_count)
	first.grab_focus()
	if pinned_key.is_empty():
		_pin(first.get_meta("key"))
	else:
		_preview(hovered.get_meta("key") if hovered else pinned_key)


func _details(rivals: bool) -> void:
	summary.hide()
	var dialog := AcceptDialog.new()
	dialog.title = "OPPONENTS" if rivals else "DRAFT_COLLECTION"
	add_child(dialog)
	dialog.confirmed.connect(dialog.queue_free)
	dialog.canceled.connect(dialog.queue_free)
	var scroll := ScrollContainer.new()
	dialog.add_child(scroll)
	var rows := VBoxContainer.new()
	scroll.add_child(rows)
	rows.size_flags_horizontal = SIZE_EXPAND_FILL
	if rivals:
		for i in range(1, State.SEATS):
			var seat := state.seats[i]
			_line(rows, "%d · %s" % [i + 1, tr(seat.hero.title)], GOLD)
			var names := PackedStringArray()
			for card in seat.snapshot:
				names.append(tr("CARD_" + card.key))
			_line(rows, ", ".join(names) if names.size() else "—")
	else:
		_deck_rows(rows, dialog)
	_line(rows, tr("POOL_LEFT"), GOLD)
	for key in CARDS:
		_line(rows, "%s   × %d" % [tr("CARD_" + key), state.remaining[key]])
	dialog.popup_centered(Vector2i(700, 438))


func _line(rows: Control, value: String, color := Color.WHITE) -> void:
	var label := Label.new()
	label.text = value
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_color_override("font_color", color)
	rows.add_child(label)


func _support_caption(support: Dictionary, slot: int) -> String:
	var caption := "%s · %s → " % [State.TIERS[support.tier], tr(SLOT_NAMES[support.kind])]
	if slot < 0:
		return caption + tr("RESERVE")
	var target: Dictionary = player.targets()[slot]
	return caption + "%s %d (#%d)" % [tr(SLOT_NAMES[target.kind]), target.number, slot + 1]


func _deck_rows(rows: Control, dialog: AcceptDialog) -> void:
	for support in player.supports:
		var options := OptionButton.new()
		rows.add_child(options)
		options.add_item(_support_caption(support, -1), 0)
		var slots := player.targets()
		for i in slots.size():
			if support.kind != 2 and slots[i].kind != support.kind:
				continue
			var caption := _support_caption(support, i)
			for other in player.supports:
				if other.slot == i and other != support:
					caption += "   (%s → %s)" % [State.TIERS[other.tier], tr("RESERVE")]
			options.add_item(caption, i + 1)
			if support.slot == i:
				options.select(options.item_count - 1)
		options.item_selected.connect(func(index: int):
			player.assign(support, options.get_item_id(index) - 1)
			dialog.queue_free()
			_details(false)
		)
	_line(rows, tr("DRAFT_COLLECTION"), GOLD)
	for card in owned:
		var caption := tr("CARD_" + card.key) + "  " + "★".repeat(card.stars)
		if not player.partner(card):
			_line(rows, caption)
			continue
		var button := Button.new()
		button.text = caption + "   ·   " + tr("UPGRADE")
		rows.add_child(button)
		button.pressed.connect(_upgrade.bind(card, dialog))


func _upgrade(card: State.DeckCard, dialog: AcceptDialog) -> void:
	var check := ConfirmationDialog.new()
	dialog.add_child(check)
	check.title = tr("CARD_" + card.key)
	check.dialog_text = tr("UPGRADE_WARNING") % [card.stars + 1, 4 if card.stars == 1 else 6,
		3 if card.stars == 1 else 5]
	check.canceled.connect(check.queue_free)
	check.confirmed.connect(func():
		player.upgrade(card)
		_refresh_collection()
		dialog.queue_free()
		_details(false)
	)
	check.popup_centered()


func _unhandled_input(event: InputEvent) -> void:
	if is_visible_in_tree() and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		closed.emit()
