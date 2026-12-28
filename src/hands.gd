class_name Hands
## Arms and hands. Nobody shares a pair: Ebbe's are burnt stubs, Nan's are
## dough, Clement's are all knuckle with the nails bitten off.

const FAT := {"ebbe": 23.0, "nan": 24.0, "clement": 15.0}
const LONG := {"ebbe": 48.0, "nan": 36.0, "clement": 60.0}


## A sleeve or bare arm along a bent path, [x, y, half width] per joint.
static func arm(b: Block, joints: Array, tint: Color) -> void:
	var mid := PackedVector2Array()
	var wide := PackedVector2Array()
	for j: Array in joints:
		mid.append(Vector2(j[0], j[1]))
		wide.append(Vector2(j[2], 0))
	mid = Block.curve(mid, false, 5)
	wide = Block.curve(wide, false, 5)
	var left := PackedVector2Array()
	var right := PackedVector2Array()
	for i in mid.size():
		var side := (mid[mini(i + 1, mid.size() - 1)] - mid[maxi(i - 1, 0)]).orthogonal().normalized()
		left.append(mid[i] - side * wide[i].x)
		right.append(mid[i] + side * wide[i].x)
	var p := left.duplicate()
	for i in range(right.size() - 1, -1, -1):
		p.append(right[i])
	if tint == Palette.INK:
		var lit := PackedVector2Array()
		for q in p:
			lit.append(q + Block.LIGHT * 6.0)
		b.fill(b.whittle(lit, true, 20, 2), Palette.PAPER)
	# the inside of a sharp bend folds over itself; keep only the outline
	var whole := PackedVector2Array()
	for part: PackedVector2Array in Geometry2D.offset_polygon(p, 0.5):
		if Block.area(part) > Block.area(whole):
			whole = part
	b.shape(whole, tint, 8)
	if tint == Palette.PAPER:
		return
	# cloth pulls in long folds from the inside of the elbow
	var bend := mid.size() / 2
	var crook := mid[bend]
	var pull := (mid[0] + mid[-1]) * 0.5 - crook
	var ink := Palette.PAPER if tint == Palette.INK else Palette.INK
	var root := crook + pull.normalized() * wide[bend].x * 0.55
	for k: Array in [[-0.95, 1.25, 9.0], [0.25, 1.0, 6.0], [1.15, 1.4, 8.0]]:
		var way := (-pull).normalized().rotated(k[0])
		var tip: Vector2 = root + way * wide[bend].x * k[1]
		b.cut(PackedVector2Array([root + way * 7.0, root.lerp(tip, 0.5) + way.orthogonal() * 3.0, tip]), k[2], 0.6, ink)


static func _finger(b: Block, who: String, base: Vector2, turn: float, reach: float) -> void:
	var keep := b.xf
	b.xf = b.xf * Transform2D(turn, base)
	var h: float = FAT[who] * 0.5
	match who:
		"ebbe":
			b.slab([-h, 4, -h * 1.05, -reach * 0.6, -h * 0.8, -reach, h * 0.7, -reach - 2, h * 1.05, -reach * 0.6, h, 4], Palette.PAPER, 6)
			if reach > h * 3:
				b.line([-h * 0.5, -reach + 4, -h * 0.4, -reach + 12, h * 0.4, -reach + 12, h * 0.5, -reach + 3], 3, 3)
				for i in 3:
					b.line([-4 + i * 4, -reach * 0.35, -6 + i * 5, -reach * 0.35 - 6], 2, 1)
		"nan":
			b.blob([-h, 5, -h * 1.25, -reach * 0.45, -h * 0.65, -reach * 0.95, h * 0.5, -reach, h * 1.2, -reach * 0.45, h, 5], Palette.PAPER, 6)
			b.line([-h * 0.7, -reach * 0.42, h * 0.1, -reach * 0.38], 3, 1)
		"clement":
			b.blob([-h * 0.8, 4, -h * 0.7, -reach * 0.38, -h * 1.25, -reach * 0.5, -h * 0.7, -reach * 0.62, -h * 0.7, -reach * 0.95,
					h * 0.6, -reach, h * 0.75, -reach * 0.62, h * 1.2, -reach * 0.5, h * 0.7, -reach * 0.38, h * 0.8, 4], Palette.PAPER, 5)
			b.line([-h * 0.4, -reach * 0.88, h * 0.35, -reach * 0.89], 3, 3)
			b.line([-h * 0.5, -reach * 0.5, h * 0.6, -reach * 0.52], 2, 2)
	b.xf = keep


## Fingers up the page before turning. up says how many are held out.
static func open(b: Block, who: String, at: Vector2, turn: float, flip: float, spread := 0.18, up := 4, back := false) -> void:
	var fat: float = FAT[who]
	var reach: float = LONG[who]
	var keep := b.xf
	b.xf = b.xf * Transform2D(turn, Vector2(flip, 1), 0, at)
	var w := fat * 2.0 if who != "clement" else fat * 1.9
	_finger(b, who, Vector2(-w * 0.8, 10), -0.95 - spread, reach * 0.8)
	for i in 4:
		var k := i - 1.5
		# two fingers keep together, the rest wander
		var stray: float = [-0.13, 0.05, -0.04, 0.17][i] + b.rng.randf_range(-0.05, 0.05)
		var long: float = reach * [0.86, 1.1, 1.0, 0.72][i] * b.rng.randf_range(0.92, 1.06)
		if who == "ebbe" and i == 2:
			long = reach * 0.5   # gun three
		if i >= up:
			b.blob([k * fat - fat * 0.5, -fat * 0.4, k * fat, -fat * 1.35, k * fat + fat * 0.5, -fat * 0.4], Palette.PAPER, 5)
		else:
			_finger(b, who, Vector2(k * fat * 0.98, -fat * 0.6), k * spread + stray, long)
	b.blob([-w, -6, -w * 0.5, -fat * 0.75, w * 0.5, -fat * 0.75, w, -4, w * 0.95, w * 0.8, w * 0.5, w * 1.25, -w * 0.5, w * 1.25, -w * 0.95, w * 0.7], Palette.PAPER, 7)
	if not back:
		b.line([-w * 0.5, w * 0.1, -w * 0.1, w * 0.35, 0, w * 0.8], 3, 5)
	elif who == "ebbe":
		b.chips(Block.pts([-w * 0.6, 0, w * 0.6, 0, w * 0.4, w * 0.8, -w * 0.4, w * 0.8]), 14, 3, Palette.INK)
	elif who == "nan":
		for i in 4:
			b.line([(i - 1.5) * fat - 3, -2, (i - 1.5) * fat + 3, 1], 5, 3)
	else:
		for i in 4:
			b.line([(i - 1.5) * fat, -fat * 0.4, (i - 1.5) * fat * 0.5, w * 0.6], 4, 1)
	b.xf = keep


static func fist(b: Block, who: String, at: Vector2, turn: float, flip: float) -> void:
	var size: float = {"ebbe": 1.08, "nan": 1.0, "clement": 0.74}[who]
	var keep := b.xf
	b.xf = b.xf * Transform2D(turn, Vector2(flip * size, size), 0, at)
	b.blob([-20, -34, 20, -40, 46, -24, 50, 10, 34, 34, -8, 34, -24, 10], Palette.PAPER, 7)
	for i in 4:
		var y := -34.0 + i * 17.0
		var x: float = [-38, -44, -41, -32][i]
		if who == "ebbe" and i == 2:
			x = -24
		b.blob([x, y + 3, x + 10, y - 4, 8, y - 4, 14, y + 6, 8, y + 14, x + 8, y + 14, x - 3, y + 10], Palette.PAPER, 6)
		if who == "clement":
			b.line([x + 8, y, x + 6, y + 9], 4, 2)
	b.blob([14, -38, -6, -46, -34, -40, -38, -30, -26, -26, 2, -28, 20, -24], Palette.PAPER, 6)
	if who == "ebbe":
		b.chips(Block.pts([16, -24, 42, -16, 40, 14, 22, 24]), 10, 3, Palette.INK)
	else:
		b.line([28, -20, 36, 0, 30, 20], 5, 2)
	b.xf = keep


## A hand lying on wood, fingers toward us.
static func flat(b: Block, who: String, at: Vector2, turn: float, flip: float) -> void:
	open(b, who, at, PI + turn, flip, 0.12, 4, true)


## Nan's hand held out flat for whatever she's owed. Fingers to the left.
static func beg(b: Block, at: Vector2, turn: float) -> void:
	var keep := b.xf
	b.xf = b.xf * Transform2D(turn, at)
	b.blob([70, -26, 20, -22, -20, -8, -58, -18, -88, -28, -98, -16, -78, 4, -30, 26, 30, 36, 72, 28], Palette.PAPER, 9)
	b.line([-90, -10, -50, 4, -10, 14], 5, 1)
	b.line([-64, 6, -30, 18], 5, 1)
	b.line([-12, -4, 18, 2, 44, -2], 1, 5)
	b.blob([34, -18, 10, -36, -8, -54, -26, -54, -24, -38, -6, -20, 8, -4, 30, 0], Palette.PAPER, 7)
	b.line([-20, -49, -12, -45], 3, 2)
	b.xf = keep


## Clement's wrist gives out and the fingers hang in the curls.
static func droop(b: Block, at: Vector2, turn: float) -> void:
	var keep := b.xf
	b.xf = b.xf * Transform2D(turn, at)
	_finger(b, "clement", Vector2(-34, -40), -0.75, 40)
	b.blob([18, 30, 26, -14, 10, -44, -24, -56, -52, -44, -56, -26, -30, -12, -10, -4, -10, 28], Palette.PAPER, 7)
	_finger(b, "clement", Vector2(-20, -22), PI - 0.1, 50)
	_finger(b, "clement", Vector2(-36, -28), PI + 0.12, 62)
	_finger(b, "clement", Vector2(-50, -36), PI + 0.42, 54)
	b.line([-40, -44, -14, -40, 8, -20], 2, 4)
	b.xf = keep
