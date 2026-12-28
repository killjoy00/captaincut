class_name Face
## Parts every face shares. Shapes and poses belong to each star.

const MOODS: Array[String] = ["pleased", "angry", "greedy", "suspicious", "hurt", "lying"]

## Set while cutting a blink.
static var shut := false


## up and down are how far each lid opens, 0 to 1. slant tips the outer corner.
static func eye(b: Block, c: Vector2, w: float, h: float, up: float, down: float,
		look: Vector2, slant := 0.0, pupil := 7.0) -> void:
	if shut:
		up = 0.05
		down = 0.05
	var hw := w * 0.5
	var turn := Transform2D(slant, c)
	var lid := Block.curve(PackedVector2Array([Vector2(-hw, 1), Vector2(-hw * 0.5, -h * up * 0.92),
			Vector2(hw * 0.25, -h * up), Vector2(hw, 0)]), false, 4)
	var under := Block.curve(PackedVector2Array([Vector2(-hw, 1), Vector2(-hw * 0.4, h * down * 0.9),
			Vector2(hw * 0.45, h * down), Vector2(hw, 0)]), false, 3)
	for i in lid.size():
		lid[i] = turn * (lid[i] + Vector2(0, b.rng.randf_range(-0.8, 0.8)))
	for i in under.size():
		under[i] = turn * under[i]
	var ball := lid.duplicate()
	for i in range(under.size() - 2, 0, -1):
		ball.append(under[i])
	b.fill(ball, Palette.PAPER)
	if pupil > 0.0:
		var dot := PackedVector2Array()
		for i in 9:
			dot.append(turn * (look + Vector2.from_angle(i * TAU / 9.0 + 0.3) * pupil * b.rng.randf_range(0.9, 1.1)))
		for part: PackedVector2Array in Geometry2D.intersect_polygons(dot, ball):
			b.fill(part, Palette.INK)
	# heavy top lid, thin bottom lid
	lid.append(turn * Vector2(hw + 7, 4))
	b.cut(lid, 5.0, 7.0)
	b.cut(under, 2.0, 3.5)


static func brow(b: Block, flat: Array, w0: float, w1: float, hairs := 7, hair := 11.0) -> void:
	var p := Block.curve(Block.pts(flat), false, 4)
	b.cut(p, w0, w1)
	for i in hairs:
		var t := (i + 0.5) / hairs
		var at := Block.along(p, t)
		var lean := lerpf(-0.6, 0.6, t) + b.rng.randf_range(-0.3, 0.3)
		b.cut(PackedVector2Array([at, at + Vector2(lean, -1.0).normalized() * hair * b.rng.randf_range(0.7, 1.4)]), 4.5, 0.8)


## An open mouth: black hole with whatever teeth are left, [x, width, height, from_top].
static func gob(b: Block, flat: Array, teeth: Array, w := 5.0) -> void:
	var hole := b.whittle(Block.curve(Block.pts(flat), true, 4), true, 12.0, 1.0)
	b.fill(hole, Palette.INK)
	for t: Array in teeth:
		var x: float = t[0]
		var top := -INF if t[3] else INF
		var ys: Array[float] = []
		for i in hole.size():
			var p := hole[i]
			var q := hole[(i + 1) % hole.size()]
			if (p.x <= x) != (q.x <= x):
				ys.append(p.lerp(q, (x - p.x) / (q.x - p.x)).y)
		if ys.is_empty():
			continue
		top = ys.min() if t[3] else ys.max()
		var d: float = t[2] if t[3] else -t[2]
		var hw: float = t[1] * 0.5
		var tooth := PackedVector2Array([Vector2(x - hw, top - signf(d) * 6), Vector2(x + hw, top - signf(d) * 6),
				Vector2(x + hw * 0.8, top + d), Vector2(x - hw * 0.7, top + d * 0.85)])
		for part: PackedVector2Array in Geometry2D.intersect_polygons(tooth, hole):
			b.fill(part, Palette.PAPER)
	b.edge(hole, w)
