extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var draft := preload("res://draft.gd").new()
	draft.hero = draft.Selection.HEROES[0]
	root.add_child(draft)
	for battle in range(1, 21):
		var index := (battle - 1) % 4
		var limit := 2 if battle <= 4 else 1
		for step in [3, 2, 2, 1][index]:
			assert(draft.battle == battle and not draft.showing_battle)
			assert(draft.grid.get_child_count() == 8 * limit)
			var start: int = ([0, 3, 5, 7][index] + step) * limit
			assert(draft.confirm.disabled)
			for i in limit:
				draft.grid.get_child(start + i).button_pressed = true
			draft.resume()
			assert(not draft.confirm.disabled)
			draft.confirm.pressed.emit()
			await process_frame
		assert(draft.showing_battle)
		if battle == 7:
			assert(draft.owned.size() == 23)
		if index == 3:
			assert(draft.owned.size() == 16 + (battle / 4 - 1) * 8)
		draft.confirm.pressed.emit()
	assert(draft.battle == 21 and draft.showing_battle and draft.owned.size() == 48)
	print("Draft OK")
	quit()
