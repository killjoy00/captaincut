class_name Block
extends RefCounted
## A carved printing block. Shapes are cut into it as flat triangles, then the
## whole thing is stamped onto a CanvasItem in one go.

## How far each color plate slipped when the sheet was printed.
const SLIP_RED := Vector2(5, -3)
const SLIP_BLUE := Vector2(-4, 4)
## Share of the shading marks that get cut. Lower is plainer.
const BUSY := 0.3
const LIGHT := Vector2(-0.55, -0.83)

var points := PackedVector2Array()
var colors := PackedColorArray()
var xf := Transform2D.IDENTITY
var rng := RandomNumberGenerator.new()
## Set by face_aside: how far a head is turned, and the head's own space.
var _aside := 0.0
var _round := 1.0
var _head := Transform2D.IDENTITY


func _init(cut_seed := 1) -> void:
	rng.seed = cut_seed


func stamp(on: CanvasItem) -> void:
	if points.is_empty():
		return
	var idx := PackedInt32Array(range(points.size()))
	RenderingServer.canvas_item_add_triangle_array(on.get_canvas_item(), idx, points, colors)


## The same block inked solid, for checking silhouettes.
func stamp_black(on: CanvasItem) -> void:
	var black := PackedColorArray()
	black.resize(points.size())
	black.fill(Palette.INK)
	var idx := PackedInt32Array(range(points.size()))
	RenderingServer.canvas_item_add_triangle_array(on.get_canvas_item(), idx, points, black)


# --- raw geometry ---------------------------------------------------------

func _tri(a: Vector2, b: Vector2, c: Vector2, col: Color) -> void:
	points.append(_place(a))
	points.append(_place(b))
	points.append(_place(c))
	colors.append(col)
	colors.append(col)
	colors.append(col)


func _place(p: Vector2) -> Vector2:
	p = xf * p
	if _aside == 0.0:
		return p
	var q := _head.affine_inverse() * p
	if absf(q.x) < _round:
		q.x += _aside * (1.0 - pow(q.x / _round, 2.0))
	return _head * q


## Turn whatever is cut next as if it sat on a head this wide. The far side
## bunches up, the near side opens out. face_front puts it back.
func face_aside(by: float, half_width: float) -> void:
	_aside = by
	_round = half_width
	_head = xf


func face_front() -> void:
	_aside = 0.0


func fill(poly: PackedVector2Array, col: Color, slip := Vector2.ZERO) -> void:
	if poly.size() < 3:
		return
	var parts: Array = [poly]
	var idx := Geometry2D.triangulate_polygon(poly)
	if idx.is_empty():
		parts = Geometry2D.offset_polygon(poly, 0.6)
	var keep := xf
	xf = xf.translated(slip)
	for part: PackedVector2Array in parts:
		idx = Geometry2D.triangulate_polygon(part)
		for i in range(0, idx.size(), 3):
			_tri(part[idx[i]], part[idx[i + 1]], part[idx[i + 2]], col)
	xf = keep


static func pts(flat: Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for i in range(0, flat.size(), 2):
		out.append(Vector2(flat[i], flat[i + 1]))
	return out


static func curve(p: PackedVector2Array, closed := true, sub := 5) -> PackedVector2Array:
	var out := PackedVector2Array()
	var n := p.size()
	var last := n if closed else n - 1
	for i in last:
		var a := p[(i - 1 + n) % n] if closed or i > 0 else p[i]
		var b := p[i]
		var c := p[(i + 1) % n]
		var d := p[(i + 2) % n] if closed or i + 2 < n else c
		for s in sub:
			out.append(b.cubic_interpolate(c, a, d, float(s) / sub))
	if not closed:
		out.append(p[n - 1])
	return out


## Break a path into short uneven facets, the way a knife leaves an edge.
func whittle(p: PackedVector2Array, closed := true, step := 13.0, amp := 1.5) -> PackedVector2Array:
	var out := PackedVector2Array()
	var n := p.size()
	var carry := 0.0
	for i in (n if closed else n - 1):
		var a := p[i]
		var b := p[(i + 1) % n]
		var length := a.distance_to(b)
		if length < 0.01:
			continue
		var side := (b - a).orthogonal() / length
		var at := carry
		while at < length:
			out.append(a.lerp(b, at / length) + side * rng.randf_range(-amp, amp))
			at += step * rng.randf_range(0.55, 1.5)
		carry = at - length
	if not closed:
		out.append(p[n - 1])
	return out


# --- marks ----------------------------------------------------------------

## What the knife left standing round a shape. Each side of the line is its own
## cut, so the two never run parallel. Nearly gone toward the light, fat away
## from it, and split where the wood gave way.
func edge(p: PackedVector2Array, w: float, closed := true, col := Palette.INK) -> void:
	var n := p.size()
	if n < 2:
		return
	var turn := 1.0
	if closed and Geometry2D.is_polygon_clockwise(p):
		turn = -1.0
	var outer := PackedVector2Array()
	var inner := PackedVector2Array()
	var gone: Array[bool] = []
	var press_out := 1.0
	var press_in := 1.0
	var skip := 0
	var most := maxf(sqrt(area(p)) * 0.085, w * 0.7) if closed else w
	for i in n:
		var before := p[(i - 1 + n) % n] if closed or i > 0 else p[i]
		var after := p[(i + 1) % n] if closed or i < n - 1 else p[i]
		var side := (after - before).orthogonal().normalized() * turn
		var shade := smoothstep(0.1, 0.95, 0.5 - 0.5 * side.dot(LIGHT))
		if rng.randf() < 0.4:
			press_out = rng.randf_range(0.45, 1.35)
		if rng.randf() < 0.4:
			press_in = rng.randf_range(0.4, 1.6)
		var out_by := w * 0.5 * lerpf(0.5, 1.0, shade) * press_out
		var in_by := w * 0.5 * lerpf(0.3, 2.3, shade) * press_in
		in_by = minf(in_by, most)
		outer.append(p[i] + side * out_by)
		inner.append(p[i] - side * in_by)
		if skip > 0:
			skip -= 1
		elif w >= 6.0 and n > 12 and shade < 0.3 and rng.randf() < 0.07:
			skip = rng.randi_range(1, 2)
		gone.append(skip > 0)
	for i in (n if closed else n - 1):
		if gone[i]:
			continue
		var j := (i + 1) % n
		_tri(outer[i], inner[i], inner[j], col)
		_tri(outer[i], inner[j], outer[j], col)


## One pass of the gouge: starts at w0, swells, runs out at w1.
func cut(p: PackedVector2Array, w0: float, w1: float, col := Palette.INK) -> void:
	var n := p.size()
	if n < 2:
		return
	var total := 0.0
	for i in n - 1:
		total += p[i].distance_to(p[i + 1])
	var run := 0.0
	var pl := Vector2.ZERO
	var pr := Vector2.ZERO
	for i in n:
		if i > 0:
			run += p[i - 1].distance_to(p[i])
		var side := (p[mini(i + 1, n - 1)] - p[maxi(i - 1, 0)]).orthogonal().normalized()
		var half := 0.5 * lerpf(w0, w1, run / maxf(total, 0.01))
		var l := p[i] + side * half * rng.randf_range(0.55, 1.4)
		var r := p[i] - side * half * rng.randf_range(0.55, 1.4)
		if i > 0:
			_tri(pl, pr, r, col)
			_tri(pl, r, l, col)
		pl = l
		pr = r


func line(flat: Array, w0: float, w1: float, col := Palette.INK) -> void:
	var p := pts(flat)
	if p.size() > 2:
		p = curve(p, false, 3)
	cut(p, w0, w1, col)


## Shading wedges, fat along path a and pointed toward path b.
func wedges(a: Array, b: Array, count: int, w: float, col := Palette.INK, ragged := 0.45) -> void:
	var pa := curve(pts(a), false, 6) if a.size() > 4 else pts(a)
	var pb := curve(pts(b), false, 6) if b.size() > 4 else pts(b)
	count = maxi(roundi(count * BUSY), 2)
	w *= 1.35
	for i in count:
		var t := (i + rng.randf_range(0.25, 0.75)) / count
		var from := along(pa, t)
		var to := from.lerp(along(pb, t), 1.0 - rng.randf() * ragged)
		var mid := from.lerp(to, 0.5) + (to - from).orthogonal() * rng.randf_range(-0.05, 0.05)
		cut(PackedVector2Array([from, mid, to]), w * rng.randf_range(0.75, 1.25), 0.6, col)


static func along(p: PackedVector2Array, t: float) -> Vector2:
	var total := 0.0
	for i in p.size() - 1:
		total += p[i].distance_to(p[i + 1])
	var want := total * clampf(t, 0.0, 1.0)
	for i in p.size() - 1:
		var d := p[i].distance_to(p[i + 1])
		if want <= d:
			return p[i].lerp(p[i + 1], want / maxf(d, 0.001))
		want -= d
	return p[p.size() - 1]


## Long broken cuts that run alongside an edge, for anything round and soft.
func follow(flat: Array, side: float, rows: int, gap: float, w: float, col := Palette.INK, cover := 0.75) -> void:
	var p := curve(pts(flat), false, 6)
	rows = maxi(roundi(rows * BUSY), 1)
	for row in rows:
		var out := PackedVector2Array()
		var inset := side * gap * (row + 0.8) * rng.randf_range(0.9, 1.15)
		for i in p.size():
			out.append(p[i] + (p[mini(i + 1, p.size() - 1)] - p[maxi(i - 1, 0)]).orthogonal().normalized() * inset)
		var at := rng.randi_range(0, 4) + row * 2
		while at < out.size() - 3 - row * 2:
			var stop := mini(at + rng.randi_range(5, 12), out.size() - 1 - row * 2)
			if rng.randf() < cover and stop - at > 2:
				var mid := (at + stop) / 2
				var fat := w * (1.0 - row * 0.17) * rng.randf_range(0.8, 1.2)
				cut(out.slice(at, mid + 1), 1.0, fat, col)
				cut(out.slice(mid, stop + 1), fat, 0.8, col)
			at = stop + rng.randi_range(1, 3)


## Broken parallel gouges across a shape. Used for shade, grain and wear.
func rake(poly: PackedVector2Array, angle: float, gap: float, w: float, col: Color,
		cover := 0.7, run := 70.0) -> void:
	gap *= 1.0 / BUSY
	w *= 1.35
	var dir := Vector2.from_angle(angle)
	var up := dir.orthogonal()
	var lo := INF
	var hi := -INF
	for p in poly:
		lo = minf(lo, p.dot(up))
		hi = maxf(hi, p.dot(up))
	var y := lo + gap * rng.randf_range(0.4, 0.9)
	while y < hi:
		var hits: Array[float] = []
		for i in poly.size():
			var a := poly[i]
			var b := poly[(i + 1) % poly.size()]
			var ya := a.dot(up)
			var yb := b.dot(up)
			if (ya <= y) != (yb <= y):
				hits.append(a.lerp(b, (y - ya) / (yb - ya)).dot(dir))
		hits.sort()
		for k in range(0, hits.size() - 1, 2):
			var x := hits[k] + rng.randf_range(2.0, run * 0.5)
			while x < hits[k + 1] - 4.0:
				var stop := minf(x + run * rng.randf_range(0.4, 1.4), hits[k + 1] - 3.0)
				if rng.randf() < cover:
					var a := dir * x + up * y
					var c := dir * stop + up * (y + rng.randf_range(-1.5, 1.5))
					var m := a.lerp(c, rng.randf_range(0.25, 0.5)) + up * rng.randf_range(-1.0, 1.0)
					var fat := w * rng.randf_range(0.6, 1.3)
					cut(PackedVector2Array([a, m]), 0.6, fat, col)
					cut(PackedVector2Array([m, c]), fat, 0.6, col)
				x = stop + rng.randf_range(5.0, run * 0.45)
		y += gap * rng.randf_range(0.75, 1.3)


## Chips where the ink or paint didn't take.
func chips(poly: PackedVector2Array, count: int, size: float, col: Color) -> void:
	var box := Rect2(poly[0], Vector2.ZERO)
	for p in poly:
		box = box.expand(p)
	count = int(count * BUSY)
	var made := 0
	var tries := 0
	while made < count and tries < count * 8:
		tries += 1
		var c := box.position + Vector2(rng.randf(), rng.randf()) * box.size
		if not Geometry2D.is_point_in_polygon(c, poly):
			continue
		var s := size * rng.randf_range(0.4, 1.3)
		var a := rng.randf() * TAU
		_tri(c + Vector2.from_angle(a) * s, c + Vector2.from_angle(a + 1.9) * s * 0.6,
				c + Vector2.from_angle(a + 3.9) * s * 0.8, col)
		made += 1


# --- whole shapes ---------------------------------------------------------

## Paper cut-out, color plate knocked off register, then the ink line.
func shape(p: PackedVector2Array, tint: Color, w := 6.0, amp := 1.5) -> PackedVector2Array:
	# big shapes get long flat facets, small ones short
	var step := clampf(sqrt(area(p)) / 10.0, 11.0, 25.0)
	var cutout := whittle(p, true, step, amp * step / 12.0)
	fill(cutout, Palette.PAPER)
	if tint == Palette.INK:
		fill(cutout, tint)
	elif tint != Palette.PAPER:
		var plate := whittle(p, true, 24.0, amp * 1.8)
		var slip := SLIP_RED if tint == Palette.BRICK else SLIP_BLUE
		fill(plate, tint, slip)
		chips(plate, int(area(p) / 1500.0), 4.0, Palette.PAPER)
	edge(cutout, w)
	return cutout


func blob(flat: Array, tint: Color, w := 6.0) -> PackedVector2Array:
	return shape(curve(pts(flat)), tint, w)


func slab(flat: Array, tint: Color, w := 6.0) -> PackedVector2Array:
	return shape(pts(flat), tint, w)


## Bare paper cleared on the side the light comes from. The far side is left
## uncut, so people sink into the wall behind them.
func margin(flat: Array, by: float, smooth := true) -> void:
	var p := curve(pts(flat)) if smooth else pts(flat)
	for part: PackedVector2Array in Geometry2D.offset_polygon(p, by * 0.62):
		if Geometry2D.is_polygon_clockwise(part):
			continue
		var ragged := whittle(part, true, 26.0, 3.0)
		for i in ragged.size():
			ragged[i] += LIGHT * by * 0.8
		fill(ragged, Palette.PAPER)


static func area(p: PackedVector2Array) -> float:
	var sum := 0.0
	for i in p.size():
		sum += p[i].cross(p[(i + 1) % p.size()])
	return absf(sum) * 0.5


func covers(at: Vector2) -> bool:
	for i in range(0, points.size(), 3):
		if Geometry2D.point_is_inside_triangle(at, points[i], points[i + 1], points[i + 2]):
			return true
	return false
