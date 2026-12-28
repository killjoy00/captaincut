class_name Hands
## Arms and mitts. Plain lumps, so the pose is all you read.


## A sleeve or a bare arm along some joints. Black ones get a paper rim to
## stand off the coat behind them.
static func arm(b: Block, joints: Array, wide: float, tint: Color) -> void:
	var p := Block.curve(Block.pts(joints), false, 4)
	if tint == Palette.INK:
		for part: PackedVector2Array in Geometry2D.offset_polyline(p, wide * 0.5 + 6.0, Geometry2D.JOIN_MITER, Geometry2D.END_BUTT):
			b.fill(b.whittle(part, true, 22.0, 1.5), Palette.PAPER)
		p.insert(0, p[0] + (p[0] - p[1]).normalized() * 14.0)
	for part: PackedVector2Array in Geometry2D.offset_polyline(p, wide * 0.5, Geometry2D.JOIN_MITER, Geometry2D.END_BUTT):
		if not Geometry2D.is_polygon_clockwise(part):
			b.shape(part, tint, 7)


## A red sleeve that belongs to the red dress behind it: no line where it joins,
## a heavy one where it stops.
static func sleeve(b: Block, joints: Array, wide: float) -> void:
	var p := Block.pts(joints)
	var n := p.size()
	for part: PackedVector2Array in Geometry2D.offset_polyline(p, wide * 0.5, Geometry2D.JOIN_MITER, Geometry2D.END_BUTT):
		if not Geometry2D.is_polygon_clockwise(part):
			b.fill(b.whittle(part, true, 22.0, 1.5), Palette.BRICK)
	var out := (p[n - 1] - p[n - 2]).normalized()
	var side := out.orthogonal() * wide * 0.5
	for k: Array in [[0.0, 11.0], [-20.0, 5.0]]:
		var a: Vector2 = p[n - 1] + side * 1.04 + out * k[0]
		var c: Vector2 = p[n - 1] - side * 1.04 + out * k[0]
		b.cut(b.whittle(PackedVector2Array([a, c]), false, 20.0, 1.2), k[1], k[1])


static func _at(b: Block, at: Vector2, turn: float, size: float, flip: float) -> Transform2D:
	var keep := b.xf
	b.xf = b.xf * Transform2D(turn, Vector2(size * flip, size), 0, at)
	return keep


static func fist(b: Block, at: Vector2, turn := 0.0, size := 1.0, flip := 1.0) -> void:
	var keep := _at(b, at, turn, size, flip)
	b.blob([-32, 6, -30, -22, -8, -32, 22, -28, 34, -8, 28, 18, 0, 26, -24, 22], Palette.PAPER, 8)
	for x: float in [-12, 3, 17]:
		b.line([x, -4, x + 1, 17], 6, 4)
	b.xf = keep


## Flat on the table, or against something.
static func flat(b: Block, at: Vector2, turn := 0.0, size := 1.0, flip := 1.0) -> void:
	var keep := _at(b, at, turn, size, flip)
	b.blob([-34, -10, -14, -24, 18, -22, 34, -4, 36, 22, 18, 34, -12, 34, -32, 20, -52, 16, -50, 2], Palette.PAPER, 8)
	for x: float in [-6, 8, 21]:
		b.line([x, 10, x + 1, 32], 6, 5)
	b.xf = keep


## Palm up, waiting to be paid.
static func beg(b: Block, at: Vector2, turn := 0.0, size := 1.0, flip := 1.0) -> void:
	var keep := _at(b, at, turn, size, flip)
	b.blob([-40, -16, -10, -8, 12, -30, 24, -24, 16, -4, 62, -12, 70, 0, 40, 16, 0, 22, -40, 14], Palette.PAPER, 8)
	b.xf = keep


## One finger out.
static func point(b: Block, at: Vector2, turn := 0.0, size := 1.0, flip := 1.0) -> void:
	var keep := _at(b, at, turn, size, flip)
	b.slab([-28, -20, 10, -24, 14, -14, 62, -14, 64, 0, 18, 2, 14, 22, -26, 20], Palette.PAPER, 8)
	b.line([-4, 6, 14, 6], 5, 4)
	b.xf = keep


## Fingers that are longer than they need to be.
static func spider(b: Block, at: Vector2, turn := 0.0, size := 1.0, flip := 1.0) -> void:
	var keep := _at(b, at, turn, size, flip)
	for f: Array in [[-22, 4, -34, 40], [-7, 8, -12, 50], [9, 8, 12, 48], [22, 2, 34, 36]]:
		b.line([f[0], f[1], f[2], f[3]], 17, 13)
		b.line([f[0], f[1] - 8, f[2], f[3] - 4], 8, 5, Palette.PAPER)
	b.blob([-30, 10, -26, -18, 0, -26, 26, -18, 30, 10, 0, 18], Palette.PAPER, 7)
	b.xf = keep
