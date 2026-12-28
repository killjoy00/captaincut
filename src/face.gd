class_name Face
## Parts every face shares. Big plain shapes, small faces: one mark for each
## feature, and the mood is in where the mark sits.

const MOODS: Array[String] = ["pleased", "angry", "greedy", "suspicious", "hurt", "lying"]

## Set while cutting a blink.
static var shut := false


## A flat piece of one color with no line round it.
static func patch(b: Block, flat: Array, tint: Color, bent := false) -> void:
	var p := Block.pts(flat)
	if bent:
		p = Block.curve(p)
	# a knife can't nibble at something this small
	b.fill(p if Block.area(p) < 900.0 else b.whittle(p, true, 16.0, 1.6), tint)


static func dot(b: Block, at: Vector2, r: float, tint := Palette.INK) -> void:
	var p := PackedVector2Array()
	for i in 9:
		p.append(at + Vector2.from_angle(i * TAU / 9.0 + 0.2) * r * b.rng.randf_range(0.92, 1.08))
	b.fill(p, tint)


## A closed eye is one cut. bend is how far the middle hangs.
static func lid(b: Block, at: Vector2, w := 26.0, bend := 5.0) -> void:
	b.line([at.x - w * 0.5, at.y, at.x, at.y + bend, at.x + w * 0.5, at.y - 1], 6, 8)


## A bead.
static func bead(b: Block, at: Vector2, r := 8.0) -> void:
	if shut:
		lid(b, at, r * 3.0, 1.0)
	else:
		dot(b, at, r)


## A round eye with a pupil that can go anywhere in it. No pupil is a blind one.
static func ball(b: Block, at: Vector2, r: float, look := Vector2.ZERO, pupil := 7.0) -> void:
	if shut:
		lid(b, at, r * 2.0, 2.0)
		return
	dot(b, at, r + 5.0)
	dot(b, at, r, Palette.PAPER)
	if pupil > 0.0:
		dot(b, at + look, pupil)


## Sweat, tears and a nose that runs, hanging from the top.
static func drip(b: Block, at: Vector2, size := 1.0) -> void:
	for k: Array in [[1.0, Palette.INK], [0.6, Palette.BLUE]]:
		var r: float = 11.0 * size * k[0]
		var mid := at + Vector2(0, 20.0 * size)
		b.fill(PackedVector2Array([mid + Vector2(0, -r * 1.9), mid + Vector2(r, 0), mid + Vector2(r * 0.6, r), mid + Vector2(-r * 0.6, r), mid + Vector2(-r, 0)]), k[1])


## An open mouth. Each tooth is [x, y, width, height] from its top left corner.
static func gob(b: Block, flat: Array, teeth: Array, bent := true) -> void:
	patch(b, flat, Palette.INK, bent)
	for t: Array in teeth:
		patch(b, [t[0], t[1], t[0] + t[2], t[1] - 1, t[0] + t[2] - 2, t[1] + t[3], t[0] + 1, t[1] + t[3] - 2], Palette.PAPER)


## Three or so days without a razor.
static func stubble(b: Block, box: Rect2, count: int) -> void:
	for i in count:
		var at := box.position + Vector2((i + b.rng.randf_range(0.1, 0.9)) / count, b.rng.randf()) * box.size
		b.cut(PackedVector2Array([at, at + Vector2(1, 10)]), 5.5, 2.5)
