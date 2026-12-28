class_name Room
## The cabin wall, the table and what is fixed to it.

const TABLE_BACK := 562.0
const TABLE_FRONT := 868.0

# Three plain bands: blue wall, bare table, dark front. Nothing back here gets
# a mark it doesn't need, so people and loot are the only busy things.


static func wall(b: Block) -> void:
	b.fill(b.whittle(Block.pts([34, 30, 1888, 24, 1894, 580, 28, 586]), true, 30, 4), Palette.BLUE)


static func table(b: Block) -> void:
	var top := Block.pts([44, TABLE_BACK, 1880, TABLE_BACK - 4, 1908, TABLE_FRONT, 14, TABLE_FRONT + 4])
	b.fill(b.whittle(top, true, 26, 2.5), Palette.PAPER)
	b.line([40, TABLE_BACK, 960, TABLE_BACK - 3, 1884, TABLE_BACK - 4], 10, 11)


static func floor_boards(b: Block) -> void:
	b.fill(b.whittle(Block.pts([14, TABLE_FRONT, 1908, TABLE_FRONT - 3, 1886, 1052, 36, 1056]), true, 30, 4), Palette.INK)


## Four boxes that came from four ships. half is half the width, tall the
## height of the front, deep how far back the rim goes.
static func crate(b: Block, which: int) -> void:
	var half: float = [204, 150, 214, 158][which]
	var tall: float = [112, 158, 96, 132][which]
	var deep: float = [46, 40, 58, 44][which]
	var boards: int = [2, 4, 2, 3][which]
	var skew: float = [16, -14, 26, -22][which]
	var back := Vector2(skew, -tall - deep)
	b.margin([-half, -tall, -half + 26 + back.x, back.y, half - 26 + back.x, back.y - 3, half, -tall, half - 4, 6, -half + 5, 6], 9, false)
	b.slab([-half, -tall, -half + 26 + back.x, back.y, half - 26 + back.x, back.y - 3, half, -tall, half, -tall + 14, -half, -tall + 14], Palette.PAPER, 8)
	b.fill(b.whittle(Block.pts([-half + 14, -tall, -half + 36 + back.x, back.y + 10, half - 36 + back.x, back.y + 8, half - 14, -tall])), Palette.INK)
	var each := tall / boards
	if which == 1:
		_upright(b, half, tall)
		boards = 0
	var gap := 10.0 if which == 3 else 3.0
	if which == 3:
		b.fill(b.whittle(Block.pts([-half + 4, -tall + 4, half - 4, -tall + 4, half - 6, 4, -half + 6, 4])), Palette.INK)
	for i in boards:
		var y0 := -tall + i * each + b.rng.randf_range(-2, 2)
		var y1 := y0 + each - gap
		var l := -half + b.rng.randf_range(-4, 7)
		var r := half + b.rng.randf_range(-7, 4)
		b.slab([l, y0, r, y0 - 2, r - 1, y1, l + 1, y1], Palette.PAPER, 7)
	match which:
		0:
			# long flat box, corner irons
			for x: float in [-half, half - 26]:
				b.slab([x, -tall + 2, x + 28, -tall, x + 26, -tall + 34, x + 2, -tall + 34], Palette.INK, 4)
				b.slab([x, -30, x + 28, -32, x + 26, 6, x + 2, 6], Palette.INK, 4)
		1:
			# rope through two holes
			b.line([-60, -112, -30, -78, 24, -74, 58, -114], 13, 13)
			b.line([-58, -108, -30, -80, 24, -76, 56, -110], 5, 5, Palette.PAPER)
		2:
			# fish box: shallow, mended with a stave, still wet
			b.slab([-134, -tall + 14, 150, -28, 144, -8, -140, -tall + 34], Palette.BRICK, 7)
			for n in [[-122, -tall + 25], [-108, -tall + 28], [126, -24], [135, -18]]:
				b.line([n[0], n[1], n[0] + 4, n[1] + 2], 7, 5)
			for x in [-168, -60, 70, 176]:
				b.line([x, 6, x + 2, 18], 9, 3)
		3:
			# one strap gone, the other hanging
			b.slab([-86, -tall - 2, -62, -tall - 3, -60, 6, -84, 6], Palette.INK, 4)
			for y in [-tall + 16, -tall * 0.5, -12]:
				b.fill(Block.pts([-77, y - 4, -70, y - 3, -70, y + 4, -77, y + 3]), Palette.PAPER)
			b.slab([64, -tall - 2, 88, -tall - 3, 92, -tall + 44, 112, -tall + 74, 96, -tall + 86, 70, -tall + 52], Palette.INK, 4)
			b.line([72, -tall + 60, 74, 4], 4, 2)
			b.line([88, -tall + 84, 90, 4], 4, 2)


static func _upright(b: Block, half: float, tall: float) -> void:
	# boards on end, one kicked in, held by two battens
	var x := -half
	var n := 0
	for w: float in [58.0, 74.0, 50.0, 66.0, 52.0]:
		var top := -tall + b.rng.randf_range(-7, 5)
		if n == 3:
			b.slab([x, top, x + w - 3, top, x + w - 5, -tall * 0.56, x + w * 0.6, -tall * 0.44, x + w * 0.4, -tall * 0.6, x + 2, -tall * 0.5], Palette.PAPER, 7)
			b.fill(b.whittle(Block.pts([x + 2, -tall * 0.48, x + w * 0.4, -tall * 0.56, x + w * 0.6, -tall * 0.4, x + w - 5, -tall * 0.5, x + w - 4, 4, x + 2, 4])), Palette.INK)
		else:
			b.slab([x, top, x + w - 3, top - 2, x + w - 4, 6, x + 1, 6], Palette.PAPER, 7)
		x += w
		n += 1
	b.slab([-half - 4, -tall + 14, half + 3, -tall + 10, half + 2, -tall + 30, -half - 3, -tall + 36], Palette.BLUE, 7)
	b.slab([-half - 2, -26, half - 60, -24, half - 58, -6, -half - 3, -6], Palette.BLUE, 7)


static func bell(b: Block) -> void:
	Items._under(b, 44, 104)
	b.blob([-62, 0, -44, -14, -34, -56, -18, -82, 16, -84, 34, -58, 46, -14, 66, 0, 40, 12, 0, 16, -38, 11], Palette.BRICK, 9)
	b.fill(b.whittle(Block.curve(Block.pts([14, -82, 34, -58, 46, -14, 64, 0, 40, 8, 26, -14, 20, -52])), true, 12, 2), Palette.INK)
	b.line([-22, -70, -34, -40, -40, -18], 5, 2, Palette.PAPER)
	b.line([-46, -14, -4, -6, 48, -14], 4, 6)
	b.line([-34, -48, -4, -42, 34, -50], 3, 4)
	# crack that never got worse
	b.line([-22, 10, -16, -8, -24, -20, -18, -30], 6, 2)
	b.blob([-8, 12, 6, 10, 10, 22, 0, 28, -10, 22], Palette.INK, 4)
	# handle bound with cord
	b.slab([-10, -84, -12, -100, 10, -101, 11, -84], Palette.INK, 5)
	b.blob([-12, -98, -16, -126, -10, -152, 6, -156, 16, -148, 18, -124, 12, -98], Palette.PAPER, 7)
	for y in [-108, -118, -128]:
		b.line([-15, y, 0, y + 5, 16, y - 1], 4, 5)


static func note(b: Block, rows: Array) -> void:
	# paper, pinned through the top
	b.slab([-132, -76, -60, -84, 40, -78, 138, -90, 146, 20, 136, 62, 142, 98, 60, 92, -20, 104, -126, 100, -134, 30], Palette.PAPER, 8)
	b.line([-20, -82, -16, -54], 2, 3)
	b.line([124, 92, 128, 72, 140, 68], 4, 3)
	var sizes := [13.5, 30.0, 16.0, 16.0]
	var at := [Vector2(-116, -34), Vector2(-116, 24), Vector2(-116, 58), Vector2(-116, 88)]
	for i in rows.size():
		Letters.put(b, rows[i], at[i], sizes[i], Palette.BRICK if i == 1 else Palette.INK)
	# the lender's own knife
	var keep := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(0.62, 0.62), 0, Vector2(66, -26))
	b.line([54, -50, 72, -46], 6, 2)
	b.line([50, -56, 42, -48], 5, 2)
	b.slab([42, -54, 48, -58, 76, -132, 96, -124, 60, -58, 52, -48], Palette.PAPER, 6)
	b.line([56, -64, 84, -124], 2, 4)
	b.slab([64, -138, 70, -150, 108, -134, 104, -122], Palette.INK, 5)
	b.slab([80, -146, 104, -204, 118, -210, 130, -202, 126, -190, 102, -138], Palette.BLUE, 7)
	b.line([92, -156, 104, -150], 4, 4)
	b.line([98, -172, 112, -166], 4, 4)
	b.line([106, -188, 118, -182], 4, 4)
	b.xf = keep


## A torn strip with a line cut into it, propped in front of whoever spoke.
static func slip(b: Block, text: String, wide: float, to: Vector2) -> void:
	const SIZE := 26.0
	const ROW := 50.0
	var rows := Letters.wrap(text, SIZE, wide)
	var w := 0.0
	for r in rows:
		w = maxf(w, Letters.width(r, SIZE))
	var hw := w * 0.5 + 26.0
	var h := 26.0 + rows.size() * ROW
	# hangs from its top edge, however many rows it takes
	b.xf = b.xf * Transform2D(0, Vector2(0, h))
	to.y -= h
	# a tongue of paper toward whoever said it
	var from := Vector2(clampf(to.x, -hw + 34, hw - 34), clampf(to.y, -h * 0.6, -14.0))
	var side := (to - from).orthogonal().normalized()
	b.fill(PackedVector2Array([from + side * 26.0, from - side * 26.0, to + (to - from).normalized() * 12.0]), Palette.INK)
	var tongue := PackedVector2Array([from + side * 17.0, from - side * 17.0, to])
	b.fill(b.whittle(Block.pts([-hw - 9, -h - 7, hw + 6, -h - 12, hw + 11, 8, -hw - 5, 10]), true, 20, 3), Palette.INK)
	b.fill(b.whittle(Block.pts([-hw, -h, hw * 0.3, -h + 3, hw - 2, -h - 4, hw + 1, -h * 0.5, hw - 5, 0, -hw * 0.2, -3, -hw + 3, 2, -hw + 7, -h * 0.55]), true, 20, 2), Palette.PAPER)
	b.fill(tongue, Palette.PAPER)
	for i in rows.size():
		var x := -Letters.width(rows[i], SIZE) * 0.5 + b.rng.randf_range(-5, 5)
		Letters.put(b, rows[i], Vector2(x, -h + 49.0 + i * ROW), SIZE)
