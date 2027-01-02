extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	await _study_flow()
	var draft := preload("res://draft.gd").new()
	draft.hero = draft.Selection.HEROES[0]
	root.add_child(draft)
	_rules(draft)
	_distribution(draft)
	var seen := []
	for battle in range(1, 21):
		var index := (battle - 1) % 4
		var limit := 2 if battle <= 4 else 1
		for step in [3, 2, 2, 1][index]:
			assert(draft.battle == battle and not draft.showing_battle)
			assert(draft.grid.get_child_count() == 8 * limit)
			var pack := draft.state.packs[0]
			assert(pack not in seen)
			seen.append(pack)
			var start := pack.taken.size()
			assert(start == draft.taken_count)
			for i in start:
				assert(not draft.grid.get_child(i).toggle_mode)
			assert(draft.confirm.disabled)
			for i in limit:
				draft.grid.get_child(start + i).button_pressed = true
			draft.resume()
			assert(not draft.confirm.disabled)
			draft.confirm.pressed.emit()
			await process_frame
		while draft.choosing:
			draft.grid.get_child(0).pressed.emit()
		assert(draft.showing_battle)
		if index == 3:
			assert(seen.size() == 8)
			seen.clear()
			assert(draft.state.packs.is_empty())
			var total := draft.state.pool.size() + draft.state.discarded
			for seat in draft.state.seats:
				total += seat.owned.size()
			assert(total == 384)
		if battle == 7:
			assert(draft.owned.size() == 23)
		if index == 3:
			assert(draft.owned.size() == 16 + (battle / 4 - 1) * 8)
		draft.confirm.pressed.emit()
	assert(draft.battle == 21 and draft.showing_battle and draft.owned.size() == 48)
	assert(draft.player.supports.size() == 4)
	assert(draft.state.pool.is_empty())
	for count in draft.state.remaining.values():
		assert(count == 0)
	draft._details(false)
	await process_frame
	print("Draft OK")
	quit()


func _study_flow() -> void:
	var draft := preload("res://draft.gd").new()
	draft.hero = draft.Selection.HEROES[1]
	root.add_child(draft)
	draft.grid.get_child(0).button_pressed = true
	draft.study.pressed.emit()
	draft.opponents.pressed.emit()
	await process_frame
	var dialog := draft.get_child(-1) as AcceptDialog
	dialog.hide()
	dialog.queue_free()
	assert(draft.planned == 1 and draft.picks.size() == 1)
	draft.confirm.pressed.emit()
	assert(draft.player.xp == 4 and draft.owned.size() == 1)
	for i in 2:
		draft.study.pressed.emit()
		draft.study.pressed.emit()
		assert(not draft.confirm.disabled)
		draft.confirm.pressed.emit()
	assert(draft.showing_battle and draft.player.xp == 7)
	draft.confirm.pressed.emit()
	for i in 2:
		draft.study.pressed.emit()
		draft.study.pressed.emit()
		draft.confirm.pressed.emit()
	assert(draft.choosing and draft.player.xp == 11)
	draft.grid.get_child(0).pressed.emit()
	assert(draft.showing_battle and draft.player.supports[0].tier == 0)
	draft.queue_free()
	await process_frame


func _rules(draft) -> void:
	var state := preload("res://draft_state.gd").new(draft.CARDS.keys(), draft.RARITIES,
		draft.Selection.HEROES, draft.hero)
	var player := state.seats[0]
	for pack in state.packs:
		assert(pack.available.filter(func(key): return state._rarity(key) == draft.Rarity.RARE).size() == 2)
		assert(pack.available.filter(func(key): return state._rarity(key) == draft.Rarity.COMMON).size() == 14)
	var first := state.packs[0]
	var choices := []
	for i in 8:
		choices.append(["", ""])
	choices[0] = [first.available[0], ""]
	state.resolve(choices)
	assert(state.packs[1] == first and first.taken.size() == 1 and first.available.size() == 15)
	assert(player.xp == 4 and state.seats[1].xp == 6)
	choices[0] = ["", ""]
	for i in 7:
		state.resolve(choices)
	assert(player.xp == 7 and state.discarded == 127)
	state.open_phase(1)
	assert(player.reward() == 4 and player.xp == 7)
	state.priority = range(8)
	state.award([0, 4, 4, 0, 0, 0, 0, 0])
	state.award([4, 0, 0, 0, 0, 0, 0, 0])
	assert(state.pending[0].seat == 1 and state.pending[1].seat == 2)
	assert(state.priority.back() == 1)
	state.run_bots()
	assert(state.pending.front().seat == 0)
	state.take_support(0)
	var support: Dictionary = player.supports[0]
	player.assign(support, 3)
	assert(support.slot == -1)
	player.assign(support, 0)
	assert(support.slot == 0)
	var card := player.owned[0]
	for i in 3:
		player.owned.append(draft.State.DeckCard.new(card.key))
	player.upgrade(card)
	player.upgrade(player.owned[1])
	player.upgrade(card)
	player.upgrade(card)
	assert(player.owned.size() == 1 and card.stars == 3)


func _distribution(draft) -> void:
	seed(4242)
	var empty := false
	var multiple := false
	var totals := [[0, 0, 0], [0, 0, 0], [0, 0, 0]]
	for run in 64:
		var state := preload("res://draft_state.gd").new(draft.CARDS.keys(), draft.RARITIES,
			draft.Selection.HEROES, draft.hero)
		var copies := state.remaining.duplicate()
		for phase in 5:
			if phase:
				state.open_phase(phase)
			assert(state.packs.size() == 8)
			for pack in state.packs:
				assert(pack.available.size() == (16 if phase == 0 else 8))
				var epics := 0
				var previous := 2
				for key in pack.available:
					var rarity := state._rarity(key)
					assert(rarity <= previous)
					previous = rarity
					copies[key] -= 1
					assert(copies[key] >= 0)
					if phase in [1, 2, 3]:
						totals[phase - 1][rarity] += 1
					if rarity == draft.Rarity.EPIC:
						epics += 1
				if phase == 1:
					empty = empty or epics == 0
					multiple = multiple or epics >= 2
			var counts := [0, 0, 0]
			for key in state.pool:
				counts[state._rarity(key)] += 1
			assert(counts == state.unopened)
			if phase == 0:
				assert(counts == [80, 112, 64])
		assert(state.pool.is_empty())
		for count in copies.values():
			assert(count == 0)
		for only in 3:
			state.unopened.fill(0)
			state.unopened[only] = 1
			for i in 16:
				assert(state._weighted_rarity([55, 35, 10]) == only)
	assert(empty and multiple)
	for phase in 3:
		for rarity in 3:
			var percent: float = totals[phase][rarity] * 100.0 / 4096
			assert(absf(percent - draft.State.WEIGHTS[phase + 1][rarity]) < 4.0)
