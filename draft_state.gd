extends RefCounted

const SEATS := 8
enum Rarity { COMMON, RARE, EPIC, LEGENDARY }
const TOTALS := [192, 128, 64]
# Zero-based phase index. Opening and final packs have separate rules.
const WEIGHTS := {1: [55, 35, 10], 2: [35, 45, 20], 3: [25, 45, 30]}
const XP := [4, 2, 1, 0]
const LEVELS := [10, 26, 46, 70]
const TIERS := ["C", "B", "A", "S"]

class DeckCard:
	var key: String
	var stars := 1

	func _init(id: String) -> void:
		key = id

class Seat:
	var owned: Array[DeckCard] = []
	var studies := 0
	var xp := 0
	var supports := []
	var hero: Dictionary
	var snapshot := []

	# Four sockets on three main slots. The hero's dominant type gets two.
	func targets() -> Array:
		var main := 0 if hero.slots[0] >= hero.slots[1] else 1
		return [{"kind": main, "number": 1}, {"kind": main, "number": 1},
			{"kind": 1 - main, "number": 1}, {"kind": 2, "number": 1}]

	func assign(support: Dictionary, slot: int) -> void:
		if slot >= 0:
			if slot >= targets().size() or support.kind not in [2, targets()[slot].kind]:
				return
			for other in supports:
				if other.slot == slot:
					other.slot = -1
		support.slot = slot

	func reward(offset := 0) -> int:
		return XP[mini(studies + offset, 3)]

	func partner(card: DeckCard) -> DeckCard:
		if card.stars < 3 and card in owned:
			for other in owned:
				if other != card and other.key == card.key and other.stars == card.stars:
					return other
		return null

	func upgrade(card: DeckCard) -> void:
		var other := partner(card)
		if other:
			owned.erase(other)
			card.stars += 1

class Pack:
	var available := []
	var taken := []

var seats: Array[Seat] = []
var packs: Array[Pack] = []
var pool := []
var remaining := {}
var priority := []
var pending := []
var stock := []
var turn := 0
var discarded := 0
var rarities: Dictionary
var unopened := TOTALS.duplicate()


func _init(keys: Array, card_rarities: Dictionary, heroes: Array, hero: Dictionary) -> void:
	rarities = card_rarities
	for rarity in TOTALS.size():
		var group := keys.filter(func(key): return _rarity(key) == rarity)
		assert(not group.is_empty())
		group.shuffle()
		for i in TOTALS[rarity]:
			var key: String = group[i % group.size()]
			remaining[key] = remaining.get(key, 0) + 1
			pool.append(key)
	assert(pool.size() == 384)
	pool.shuffle()
	for i in SEATS:
		var seat := Seat.new()
		seat.hero = hero if i == 0 else heroes.pick_random()
		seats.append(seat)
		priority.append(i)
	priority.shuffle()
	for tier in TIERS:
		stock.append([0, 0, 0, 1, 1, 1, 2, 2])
	open_phase(0)


func _rarity(key: String) -> int:
	return rarities.get(key, Rarity.COMMON)


func _weighted_rarity(weights: Array) -> int:
	var total := 0
	for rarity in weights.size():
		if unopened[rarity] > 0:
			total += weights[rarity]
	var roll := randi_range(0, total - 1)
	for rarity in weights.size():
		if unopened[rarity] > 0:
			roll -= weights[rarity]
			if roll < 0:
				return rarity
	assert(false, "No weighted cards left")
	return -1


func _draw(rarity: int) -> String:
	# The pool was shuffled once, so the first match is a random remaining copy.
	var index := pool.find_custom(func(key): return _rarity(key) == rarity)
	assert(index >= 0)
	unopened[rarity] -= 1
	return pool.pop_at(index)


func open_phase(phase: int) -> void:
	turn = 0
	packs.clear()
	var batch := []
	if phase in WEIGHTS:
		for i in SEATS * 8:
			batch.append(_draw(_weighted_rarity(WEIGHTS[phase])))
		# A rarity running out mid-deal must not favour the first seats.
		batch.shuffle()
	elif phase == 4:
		assert(pool.size() == SEATS * 8)
		batch.assign(pool)
		batch.shuffle()
		pool.clear()
		unopened.fill(0)
	for seat in seats:
		seat.studies = 0
		var pack := Pack.new()
		packs.append(pack)
		if phase == 0:
			for i in 16:
				pack.available.append(_draw(Rarity.RARE if i < 2 else Rarity.COMMON))
		else:
			for i in 8:
				pack.available.append(batch.pop_back())
			pack.available.sort_custom(func(a, b): return _rarity(a) > _rarity(b))


func resolve(choices: Array) -> void:
	# Empty picks represent studying. All seats decide before any pack changes.
	var gains := []
	for i in SEATS:
		var seat := seats[i]
		var pack := packs[i]
		var gain := 0
		for key in choices[i]:
			if key == "":
				gain += seat.reward()
				seat.studies += 1
			else:
				assert(key in pack.available)
				pack.available.erase(key)
				pack.taken.append(key)
				remaining[key] -= 1
				seat.owned.append(DeckCard.new(key))
		gains.append(gain)
	award(gains)
	turn += 1
	if turn == SEATS:
		for pack in packs:
			for key in pack.available:
				remaining[key] -= 1
				discarded += 1
		packs.clear()
	else:
		packs.push_front(packs.pop_back())


func play(keys: Array, limit: int) -> void:
	var choices := [keys]
	for i in range(1, SEATS):
		var options := packs[i].available.duplicate()
		options.shuffle()
		var picks := options.slice(0, limit)
		if seats[i].reward() > 0 and randf() < 0.2:
			picks[0] = ""
		choices.append(picks)
	resolve(choices)


func award(gains: Array) -> void:
	# Each call represents one simultaneous XP event, in chronological order.
	for tier in LEVELS.size():
		var tied := []
		for i in priority:
			if seats[i].xp < LEVELS[tier] and seats[i].xp + gains[i] >= LEVELS[tier]:
				tied.append(i)
		for i in tied:
			pending.append({"seat": i, "tier": tier})
			if i != tied.back():
				priority.erase(i)
				priority.append(i)
	for i in SEATS:
		seats[i].xp += gains[i]


func take_support(kind: int) -> void:
	var entry: Dictionary = pending.front()
	var seat := seats[entry.seat]
	assert(kind in stock[entry.tier])
	stock[entry.tier].erase(kind)
	seat.supports.append({"tier": entry.tier, "kind": kind, "slot": -1})
	pending.pop_front()


func run_bots() -> void:
	while not pending.is_empty() and pending.front().seat != 0:
		take_support(stock[pending.front().tier].pick_random())


func finish_battle() -> void:
	var gains := []
	for seat in seats:
		seat.snapshot = seat.owned.duplicate()
		gains.append(4)
	award(gains)
