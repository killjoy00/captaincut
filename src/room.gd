class_name Room
## The cabin wall, the table and what is fixed to it.

const TABLE_BACK := 562.0
const TABLE_FRONT := 834.0


static func wall(b: Block) -> void:
	# the whole sheet is paper, the block doesn't quite reach its edges
	b.fill(b.whittle(Block.pts([34, 30, 1888, 24, 1894, 580, 28, 586]), true, 30, 4), Palette.INK)
	# planks. Cut by eye, so the seams wander and the gouge gets tired
	var y := 30.0
	for h: float in [96.0, 118.0, 88.0, 124.0, 120.0]:
		var next := y + h
		var x := 40.0
		while x < 1860.0:
			var to := minf(x + b.rng.randf_range(260, 620), 1884.0)
			var sag := b.rng.randf_range(-5, 5)
			b.line([x, next + sag * 0.3, lerpf(x, to, 0.4), next + sag, to, next - sag * 0.4], b.rng.randf_range(2, 4), b.rng.randf_range(4, 9), Palette.PAPER)
			x = to + b.rng.randf_range(4, 26)
		# grain in bunches, bowed, with black left between
		for bunch in 3:
			var cx := b.rng.randf_range(120, 1800)
			var wide := b.rng.randf_range(70, 190)
			var bow := b.rng.randf_range(-12, 12)
			for k in b.rng.randi_range(2, 5):
				var gy := y + h * 0.25 + k * 11.0
				if gy < next - 14.0:
					var off := b.rng.randf_range(-30, 30)
					b.line([cx - wide + off, gy, cx + off, gy + bow, cx + wide * 0.8 + off, gy + 2], 1, b.rng.randf_range(2.5, 7), Palette.PAPER)
		y = next
	# joints, nailed by different people
	for j in [[214, 30, 126, 2], [1108, 30, 126, 0], [1702, 126, 244, 1], [684, 126, 244, 1], [1690, 332, 456, 2]]:
		b.line([j[0], j[1], j[0] + 3, j[2]], 4, 4, Palette.PAPER)
		for n in j[3]:
			var at := Vector2(j[0] + [16, -20][n], lerpf(j[1], j[2], [0.3, 0.62][n]))
			b.fill(b.whittle(Block.curve(Block.pts([at.x - 5, at.y, at.x, at.y - 5, at.x + 5, at.y, at.x, at.y + 5])), true, 5, 1), Palette.PAPER)
	# one knot, with the grain going round it
	var knot := Block.curve(Block.pts([1716, 292, 1738, 280, 1764, 288, 1770, 302, 1746, 312, 1722, 306]))
	b.edge(b.whittle(knot), 5, true, Palette.PAPER)
	b.fill(b.whittle(Block.curve(Block.pts([1734, 294, 1748, 290, 1752, 300, 1740, 303]))), Palette.PAPER)
	b.line([1600, 290, 1690, 284, 1740, 264, 1790, 282, 1870, 290], 1, 4, Palette.PAPER)
	b.line([1610, 306, 1700, 314, 1746, 326, 1796, 312, 1860, 306], 4, 1, Palette.PAPER)
	# tally someone kept
	for i in 4:
		b.line([1748 + i * 15, 150 + (i % 2) * 5, 1744 + i * 16, 206 - i * 3], 6, 3, Palette.PAPER)
	b.line([1734, 196, 1812, 160], 6, 3, Palette.PAPER)
	b.line([1838, 152, 1834, 204], 6, 3, Palette.PAPER)
	# badly cleared corner
	b.rake(Block.pts([40, 470, 90, 470, 80, 570, 40, 572]), -0.7, 11, 6, Palette.PAPER, 0.7, 40)
	b.rake(Block.pts([1500, 40, 1880, 36, 1880, 60, 1500, 58]), 0.05, 9, 5, Palette.PAPER, 0.5, 60)


static func table(b: Block) -> void:
	var top := Block.pts([44, TABLE_BACK, 1880, TABLE_BACK - 4, 1908, TABLE_FRONT, 14, TABLE_FRONT + 4])
	b.fill(b.whittle(top, true, 26, 2.5), Palette.PAPER)
	b.line([40, TABLE_BACK, 960, TABLE_BACK - 3, 1884, TABLE_BACK - 4], 10, 11)
	# boards run left to right, gaps swallow crumbs
	for g in [[618, 5], [684, 6], [758, 7]]:
		b.line([30, g[0], 700, g[0] + 3, 1300, g[0] - 2, 1892, g[0] + 2], g[1], g[1] + 1)
	# grain that runs in long tongues, the way pine does
	for t in [[330, 652, 150], [890, 650, 210], [1640, 590, 160], [560, 722, 120], [1180, 640, 130], [130, 800, 90], [1560, 806, 60]]:
		for k in 3:
			var r := 1.0 - k * 0.3
			b.line([t[0] - t[2] * r, t[1] - 13 * r, t[0] + t[2] * 0.7 * r, t[1] - 9 * r, t[0] + t[2] * r, t[1], t[0] + t[2] * 0.6 * r, t[1] + 9 * r, t[0] - t[2] * r, t[1] + 12 * r], 1, 3.6 - k * 0.6)
	# knife scores and a burn
	b.line([420, 742, 474, 724], 5, 2)
	b.line([432, 752, 490, 730], 4, 1)
	b.line([1384, 640, 1420, 660], 5, 2)
	# front edge
	b.fill(b.whittle(Block.pts([12, TABLE_FRONT, 1910, TABLE_FRONT - 4, 1908, 872, 16, 876]), true, 26, 3), Palette.INK)
	b.rake(Block.pts([20, 842, 1900, 838, 1900, 866, 22, 870]), 0.0, 9, 4, Palette.PAPER, 0.4, 150)


static func floor_boards(b: Block) -> void:
	b.fill(b.whittle(Block.pts([30, 870, 1892, 868, 1886, 1052, 36, 1056]), true, 30, 4), Palette.INK)
	b.rake(Block.pts([40, 880, 1882, 880, 1880, 1044, 44, 1046]), 0.0, 24, 4, Palette.PAPER, 0.35, 170)


## Four boxes that came from four ships. half is half the width, tall the
## height of the front, deep how far back the rim goes.
static func crate(b: Block, which: int) -> void:
	var half: float = [204, 150, 214, 158][which]
	var tall: float = [112, 158, 96, 132][which]
	var deep: float = [46, 40, 58, 44][which]
	var boards: int = [3, 4, 2, 3][which]
	var skew: float = [16, -14, 26, -22][which]
	var back := Vector2(skew, -tall - deep)
	b.margin([-half, -tall, -half + 26 + back.x, back.y, half - 26 + back.x, back.y - 3, half, -tall, half - 4, 6, -half + 5, 6], 9, false)
	b.slab([-half, -tall, -half + 26 + back.x, back.y, half - 26 + back.x, back.y - 3, half, -tall, half, -tall + 14, -half, -tall + 14], Palette.PAPER, 8)
	b.fill(b.whittle(Block.pts([-half + 14, -tall, -half + 36 + back.x, back.y + 10, half - 36 + back.x, back.y + 8, half - 14, -tall])), Palette.INK)
	b.rake(Block.pts([-half + 40 + back.x, back.y + 14, half - 40 + back.x, back.y + 12, half - 30, -tall - 4, -half + 30, -tall - 4]), 0.0, 10, 3, Palette.PAPER, 0.3, 60)
	var each := tall / boards
	if which == 1:
		_upright(b, half, tall)
		boards = 0
	var gap := 15.0 if which == 3 else 3.0
	if which == 3:
		b.fill(b.whittle(Block.pts([-half + 4, -tall + 4, half - 4, -tall + 4, half - 6, 4, -half + 6, 4])), Palette.INK)
	for i in boards:
		var y0 := -tall + i * each + b.rng.randf_range(-2, 2)
		var y1 := y0 + each - gap
		var l := -half + b.rng.randf_range(-4, 7)
		var r := half + b.rng.randf_range(-7, 4)
		b.slab([l, y0, r, y0 - 2, r - 1, y1, l + 1, y1], Palette.PAPER, 7)
		var bow := b.rng.randf_range(-7, 7)
		for k in 3:
			var gy := lerpf(y0, y1, 0.3 + k * 0.2)
			b.line([l + 14 + k * 22, gy, (l + r) * 0.5 + bow * 6, gy + bow, r - 16 - k * 30, gy + 2], 1, 4)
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
			b.line([x + w * 0.3, top + 12, x + w * 0.42, -tall * 0.5, x + w * 0.3, -10], 1, 5)
			b.line([x + w * 0.65, top + 20, x + w * 0.58, -tall * 0.4], 4, 1)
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
	for i in 5:
		b.line([-116 + i * 4, 104 + i * 4, 40 + i * 14, 102 + i * 4, 150 - i * 3, 98 + i * 4], 5, 3)
	b.slab([-132, -76, -60, -84, 40, -78, 138, -90, 146, 20, 136, 62, 142, 98, 60, 92, -20, 104, -126, 100, -134, 30], Palette.PAPER, 8)
	b.line([-20, -82, -16, -54], 2, 3)
	b.line([124, 92, 128, 72, 140, 68], 4, 3)
	var sizes := [13.0, 25.0, 14.0, 14.0]
	var at := [Vector2(-112, -26), Vector2(-112, 22), Vector2(-112, 56), Vector2(-112, 84)]
	for i in rows.size():
		Letters.put(b, rows[i], at[i], sizes[i], Palette.BRICK if i == 1 else Palette.INK)
	# the lender's own knife
	b.line([54, -50, 72, -46], 6, 2)
	b.line([50, -56, 42, -48], 5, 2)
	b.slab([42, -54, 48, -58, 76, -132, 96, -124, 60, -58, 52, -48], Palette.PAPER, 6)
	b.line([56, -64, 84, -124], 2, 4)
	b.slab([64, -138, 70, -150, 108, -134, 104, -122], Palette.INK, 5)
	b.slab([80, -146, 104, -204, 118, -210, 130, -202, 126, -190, 102, -138], Palette.BLUE, 7)
	b.line([92, -156, 104, -150], 4, 4)
	b.line([98, -172, 112, -166], 4, 4)
	b.line([106, -188, 118, -182], 4, 4)


## A torn strip with a line cut into it, propped in front of whoever spoke.
static func slip(b: Block, text: String, wide: float, to: Vector2) -> void:
	const SIZE := 19.0
	var rows := Letters.wrap(text, SIZE, wide)
	var w := 0.0
	for r in rows:
		w = maxf(w, Letters.width(r, SIZE))
	var hw := w * 0.5 + 26.0
	var h := 26.0 + rows.size() * 37.0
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
		Letters.put(b, rows[i], Vector2(x, -h + 37.0 + i * 37.0), SIZE)
