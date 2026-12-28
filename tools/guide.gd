extends Node2D
## The style guide, printed with the game's own blocks so it can't drift from it.

const SIZE := Vector2i(2400, 2860)
const L := 80.0
const R := 1250.0

var t: Dictionary


func sheet_size() -> Vector2i:
	return SIZE


func _draw() -> void:
	t = JSON.parse_string(FileAccess.get_file_as_string("res://tools/guide.json"))
	draw_rect(Rect2(Vector2.ZERO, SIZE), Palette.PAPER)
	var b := Block.new(3)
	Letters.put(b, t.title, Vector2(L, 128), 50)
	Letters.put(b, t.sub, Vector2(2058, 128), 28, Palette.BRICK)
	b.cut(b.whittle(Block.pts([L - 10, 164, 2320, 158]), false, 30, 2), 12, 7)
	_inks(b)
	_line(b)
	_cuts(b)
	b.stamp(self)
	_stars()
	_hands()
	_things()
	_letters()
	_move()
	_look()
	_never()


func _head(b: Block, which: String, at: Vector2) -> void:
	Letters.put(b, t.heads[which], at, 25)


func _say(b: Block, text: String, at: Vector2, size := 17.0) -> void:
	Letters.put(b, text, at, size)


func _inks(b: Block) -> void:
	_head(b, "ink", Vector2(L, 232))
	for i in 4:
		var x := L + i * 270
		b.slab([x, 268, x + 226, 262, x + 232, 408, x - 4, 414], Palette.ALL[i], 9)
		_say(b, t.inks[i][0], Vector2(x, 458), 21)
		_say(b, t.inks[i][1], Vector2(x, 492), 15)
		var use: PackedStringArray = Letters.wrap(t.inks[i][2], 15, 190)
		for k in use.size():
			_say(b, use[k], Vector2(x, 526 + k * 30), 15)
	_say(b, t.slip[0], Vector2(L, 612))
	_say(b, t.slip[1], Vector2(L + 540, 612))


func _line(b: Block) -> void:
	_head(b, "line", Vector2(R, 232))
	# one even line, struck out
	var ring := PackedVector2Array()
	var hole := PackedVector2Array()
	for i in 72:
		var v := Vector2.from_angle(i * TAU / 72.0)
		ring.append(Vector2(R + 130, 410) + v * 112)
		hole.append(Vector2(R + 130, 410) + v * 102)
	b.fill(ring, Palette.INK)
	b.fill(hole, Palette.PAPER)
	b.line([R + 30, 516, R + 130, 412, R + 236, 300], 16, 9, Palette.BRICK)
	b.line([R + 26, 304, R + 130, 408, R + 238, 514], 9, 17, Palette.BRICK)
	_say(b, t.line[0], Vector2(R + 108, 574), 21)
	var stone := []
	for i in 11:
		var v := Vector2.from_angle(i * TAU / 11.0)
		stone.append(R + 520 + v.x * 118 * (1.0 + 0.08 * sin(i * 2.3)))
		stone.append(414 + v.y * 104 * (1.0 + 0.08 * cos(i * 1.7)))
	b.blob(stone, Palette.PAPER, 17)
	b.wedges([R + 610, 350, R + 634, 420, R + 596, 490], [R + 560, 356, R + 576, 418, R + 552, 466], 15, 10)
	_say(b, t.line[1], Vector2(R + 494, 574), 21)
	# where the light is
	b.line([R + 330, 268, R + 412, 330], 4, 9, Palette.BRICK)
	b.fill(b.whittle(Block.pts([R + 436, 348, R + 396, 338, R + 418, 308]), true, 9, 1), Palette.BRICK)
	_say(b, t.line[2], Vector2(R + 276, 254), 15)
	for i in 3:
		var rows := Letters.wrap(t.line[3 + i], 18, 330)
		for k in rows.size():
			_say(b, rows[k], Vector2(R + 730, 330 + i * 92 + k * 36), 18)


func _cuts(b: Block) -> void:
	_head(b, "cuts", Vector2(L, 700))
	for i in 6:
		var x := L + i * 376
		var box := [x, 734, x + 330, 730, x + 336, 930, x - 4, 934]
		match i:
			0:
				var p := b.slab(box, Palette.PAPER, 9)
				b.rake(p, 0.02, 13, 5, Palette.INK, 0.7, 120)
				b.blob([x + 180, 830, x + 214, 812, x + 252, 828, x + 216, 848], Palette.PAPER, 6)
				b.line([x + 206, 830, x + 226, 829], 7, 4)
			1:
				b.slab(box, Palette.PAPER, 9)
				b.wedges([x + 330, 742, x + 330, 924], [x + 190, 750, x + 210, 920], 17, 11)
				b.follow([x + 20, 890, x + 110, 910, x + 230, 900], -1.0, 3, 11, 7)
			2:
				b.slab(box, Palette.INK, 9)
				Ebbe._wool(b, Vector2(x + 160, 836), PI, 26, 120)
				Ebbe._wool(b, Vector2(x + 180, 836), 0.0, 26, 120)
			3:
				b.slab(box, Palette.BRICK, 9)
				for k in 6:
					var a := x + 30 + k * 52
					b.line([a, 742, a - 16 + k * 3, 830, a + 8 - k * 5, 924], 4, 8 + (k * 7) % 12)
			4:
				var p := b.slab(box, Palette.INK, 9)
				b.line([x + 20, 768, x + 160, 756, x + 310, 762], 5, 12, Palette.PAPER)
				b.rake(Block.pts([x + 20, 840, x + 316, 850, x + 316, 912, x + 20, 916]), 0.04, 13, 5, Palette.PAPER, 0.6, 50)
				b.chips(p, 9, 6, Palette.PAPER)
			5:
				b.slab(box, Palette.INK, 9)
				Clement._curl(b, Vector2(x + 90, 786), 46)
				Clement._curl(b, Vector2(x + 214, 800), 52)
				Clement._curl(b, Vector2(x + 128, 878), 50)
				Clement._curl(b, Vector2(x + 262, 886), 42)
		_say(b, t.cuts[i], Vector2(x, 980), 20)


func _stars() -> void:
	var b := Block.new(5)
	_head(b, "stars", Vector2(L, 1080))
	b.stamp(self)
	var show := [["ebbe", "angry"], ["ebbe", "hurt"], ["nan", "pleased"], ["clement", "lying"], ["clement", "angry"], ["nan", "angry"]]
	var seat := [0, 1, 2, 4, 5, 3]
	var where := func(i: int) -> Transform2D: return Transform2D(0, Vector2(0.56, 0.56), 0, Vector2(250 + seat[i] * 362 + (seat[i] / 2) * 40, 1446))
	for i in 6:
		draw_colored_polygon(where.call(i) * PackedVector2Array([Vector2(-292, -590), Vector2(292, -590), Vector2(292, 0), Vector2(-292, 0)]), Palette.INK)
	for i in 6:
		Stars.body(show[i][0], show[i][1], where.call(i)).stamp(self)
	for i in 6:
		draw_colored_polygon(where.call(i) * PackedVector2Array([Vector2(-330, 0), Vector2(330, 0), Vector2(330, 60), Vector2(-330, 60)]), Palette.PAPER)
	for i in 6:
		Stars.hands(show[i][0], show[i][1], where.call(i)).stamp(self)
	for i in 3:
		var x := 90.0 + i * 764
		b = Block.new(60 + i)
		_say(b, t.stars[i], Vector2(x, 1558), 21)
		b.stamp(self)
		for k in 2:
			var small: float = [0.17, 0.09][k]
			Stars.body(Stars.ORDER[i], "suspicious", Transform2D(0, Vector2(small, small), 0, Vector2(x + 470 + k * 110, 1574))).stamp_black(self)


func _hands() -> void:
	var b := Block.new(7)
	_head(b, "hands", Vector2(L, 1680))
	b.xf = Transform2D(0, Vector2(L + 70, 1800))
	Hands.open(b, "ebbe", Vector2(10, 10), -0.1, 1)
	Hands.fist(b, "ebbe", Vector2(172, 0), 0.1, 1)
	b.xf = Transform2D(0, Vector2(L + 470, 1800))
	Hands.beg(b, Vector2(20, 20), 0.0)
	Hands.fist(b, "nan", Vector2(170, 0), 0.0, 1)
	b.xf = Transform2D(0, Vector2(L + 830, 1800))
	Hands.droop(b, Vector2(20, 24), 0.0)
	Hands.open(b, "clement", Vector2(130, 12), 0.2, 1)
	b.xf = Transform2D.IDENTITY
	for i in 3:
		_say(b, t.hands[i], Vector2(L + [10, 410, 780][i], 1912), 18)
	b.stamp(self)


func _things() -> void:
	var b := Block.new(8)
	_head(b, "things", Vector2(R, 1680))
	b.stamp(self)
	var show := [["ruby", 100, 1.0], ["rum", 290, 1.05], ["gun", 520, 1.0], ["clock", 740, 0.95], ["coins", 950, 1.0]]
	for s in show:
		b = Block.new(hash(s[0]))
		b.xf = Transform2D(0, Vector2(s[2], s[2]), 0, Vector2(R + s[1], 1870))
		Items.draw(b, s[0])
		b.stamp(self)


func _letters() -> void:
	var b := Block.new(9)
	_head(b, "letters", Vector2(L, 2010))
	for i in 3:
		Letters.put(b, t.letters[i], Vector2(L, 2076 + i * 54), 25)
	b.xf = Transform2D(-0.02, Vector2(L + 930, 2190))
	Room.slip(b, t.say, 400, Vector2(-180, 30))
	b.xf = Transform2D.IDENTITY
	b.stamp(self)


func _move() -> void:
	var b := Block.new(10)
	_head(b, "move", Vector2(R, 2010))
	for i in 3:
		_say(b, t.move[i], Vector2(R + i * 360, 2316), 17)
	for i in 3:
		var at := Transform2D(0, Vector2(0.4, 0.4), 0, Vector2(R + 150 + i * 360, 2262))
		draw_rect(Rect2(R + i * 360, 2044, 310, 218), Palette.INK)
		var who := "nan"
		at.origin.y += [9, -13, 4][i]
		Stars.body(who, "greedy" if i == 0 else "suspicious", at, mini(i, 1)).stamp(self)
		draw_rect(Rect2(R + i * 360 - 20, 2262, 350, 30), Palette.PAPER)
	b.stamp(self)


## The same jug on a busy table and a bare one.
func _look() -> void:
	var b := Block.new(14)
	_head(b, "look", Vector2(L, 2400))
	for i in 2:
		var x := L + i * 560
		var box := [x, 2434, x + 480, 2430, x + 484, 2634, x - 3, 2638]
		b.slab(box, Palette.PAPER, 8)
		b.fill(b.whittle(Block.pts([x, 2434, x + 480, 2431, x + 482, 2528, x, 2530])), Palette.INK)
		if i == 0:
			b.rake(Block.pts([x + 6, 2440, x + 474, 2438, x + 474, 2522, x + 6, 2524]), 0.0, 7, 5, Palette.PAPER, 0.9, 160)
			b.rake(Block.pts([x + 6, 2534, x + 474, 2534, x + 474, 2628, x + 6, 2630]), 0.0, 6, 5, Palette.INK, 0.9, 160)
		var keep := b.xf
		b.xf = Transform2D(0, Vector2(1.15, 1.15), 0, Vector2(x + 130, 2606))
		Items.draw(b, "powder")
		b.xf = Transform2D(0, Vector2(1.15, 1.15), 0, Vector2(x + 330, 2606))
		Items.draw(b, "rum")
		b.xf = keep
		_say(b, t.line[i], Vector2(x + 210, 2686), 21)
	for i in 3:
		_say(b, t.look[i], Vector2(R, 2486 + i * 62), 22)
	b.stamp(self)


func _never() -> void:
	var b := Block.new(12)
	b.cut(b.whittle(Block.pts([L - 10, 2732, 2320, 2726]), false, 30, 2), 7, 11)
	Letters.put(b, t.heads.never, Vector2(L, 2806), 32, Palette.BRICK)
	var x := L + 210
	for row: String in t.never:
		_say(b, row, Vector2(x, 2804), 19)
		x += Letters.width(row, 19) + 54
	b.stamp(self)
