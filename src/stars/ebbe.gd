class_name Ebbe
## Gunner, 44. A block with one eyebrow. Wool in the ears, nose broken twice on
## one hatch. He barely moves, so the eyebrow does the work.

## Where the head goes and how far it tips.
const HEAD := {
	"pleased": [0, 0, 0.0], "angry": [6, 16, 0.0], "greedy": [70, 44, 0.12],
	"suspicious": [-22, 2, -0.17], "hurt": [-14, 40, -0.06], "lying": [0, -14, 0.0],
}


static func body(b: Block, mood: String) -> void:
	var keep := b.xf
	match mood:
		"greedy": b.xf = b.xf * Transform2D(0, Vector2(1.02, 0.94), -0.14, Vector2.ZERO)
		"hurt": b.xf = b.xf * Transform2D(0, Vector2(0.94, 0.9), 0.04, Vector2.ZERO)
		"angry": b.xf = b.xf * Transform2D(0, Vector2(1.06, 1.04), 0, Vector2.ZERO)
	Face.patch(b, [-226, 24, -236, -180, -204, -284, -104, -334, 92, -342, 194, -302, 234, -196, 226, 24], Palette.INK)
	# two buttons left out of three
	Face.dot(b, Vector2(0, -236), 9, Palette.PAPER)
	Face.dot(b, Vector2(2, -112), 9, Palette.PAPER)
	b.line([-1, -178, 6, -170, 0, -162], 4, 3, Palette.PAPER)
	# patch, sewn on by himself
	Face.patch(b, [66, -216, 128, -224, 134, -160, 72, -154], Palette.BRICK)
	for s: Array in [[82, -228, 84, -210], [110, -231, 112, -213], [124, -194, 142, -196], [60, -186, 78, -188], [88, -166, 90, -148], [114, -168, 118, -150]]:
		b.line(s, 5, 4, Palette.PAPER)
	b.xf = keep
	var h: Array = HEAD[mood]
	b.xf = keep * Transform2D(h[2], Vector2(h[0], h[1] - 330)) * Transform2D(0, Vector2(0, 330))
	if mood == "hurt":
		_side(b)
	else:
		_front(b, mood)
	b.xf = keep * Transform2D(h[2] * 0.4, Vector2(h[0] * 0.8, h[1] * 0.8))
	b.slab([-106, -346, 98, -352, 112, -308, -110, -302], Palette.PAPER, 8)
	for x: float in [-78, -46, -12, 22, 56, 84]:
		b.line([x, -336, x + 3, -318], 5, 4)
	b.xf = keep


static func _wool(b: Block, at: Vector2) -> void:
	var lumps := [[0, -17, 16], [14, 2, 15], [-3, 14, 14]]
	for k: Array in lumps:
		Face.dot(b, at + Vector2(k[0], k[1]), k[2] + 6)
	for k: Array in lumps:
		Face.dot(b, at + Vector2(k[0], k[1]), k[2], Palette.PAPER)


static func _front(b: Block, mood: String) -> void:
	# how far the features have slid round the block
	var f: float = {"greedy": 16, "suspicious": -14}.get(mood, 0)
	_wool(b, Vector2(-94, -430))
	_wool(b, Vector2(92, -436))
	var tall := 18.0 if mood == "lying" else 0.0
	b.slab([-80, -322, -86, -500 - tall, -68, -522 - tall, 64, -528 - tall, 84, -500 - tall, 82, -322], Palette.PAPER, 9)
	if mood == "angry":
		# it fills him from the collar up
		Face.patch(b, [-78, -326, -80, -420, -40, -413, 4, -420, 40, -412, 79, -420, 78, -326], Palette.BRICK)
	Face.stubble(b, Rect2(-72, -386, 144, 44), 22)
	for p: Array in [[50, -412], [62, -404], [54, -396], [68, -416], [66, -392], [44, -402]]:
		Face.dot(b, Vector2(p[0] + f * 0.5, p[1]), 3.4)
	var nose := [f + 3, -450, f + 15, -428, f - 3, -414, f + 15, -396, f - 16, -392]
	match mood:
		"pleased":
			b.line([-54, -478, 0, -486, 54, -480], 14, 14)
			Face.lid(b, Vector2(-30, -444), 28, -9)
			Face.lid(b, Vector2(32, -446), 28, -9)
			b.line([-30, -360, 8, -356, 34, -372], 8, 9)
		"angry":
			Face.bead(b, Vector2(-30, -430), 8)
			Face.bead(b, Vector2(32, -430), 8)
			b.line([-62, -464, -30, -448, 2, -440, 34, -449, 64, -466], 22, 22)
			Face.gob(b, [-42, -376, 44, -379, 46, -346, -44, -344], [[-34, -370, 14, 20], [-15, -370, 14, 20], [4, -371, 14, 20], [23, -371, 14, 20]], false)
		"greedy":
			b.line([f - 52, -468, f, -462, f + 52, -470], 15, 15)
			Face.ball(b, Vector2(f - 30, -436), 15, Vector2(6, 7), 8)
			Face.ball(b, Vector2(f + 34, -438), 15, Vector2(6, 7), 8)
			b.line([f - 18, -360, f + 24, -362], 8, 8)
			Face.patch(b, [f + 10, -362, f + 32, -363, f + 30, -346, f + 14, -346], Palette.BRICK)
		"suspicious":
			b.line([f - 58, -486, f, -464, f + 58, -450], 15, 16)
			Face.ball(b, Vector2(f - 32, -446), 17, Vector2(8, 1), 7)
			Face.bead(b, Vector2(f + 36, -430), 7)
			b.line([f - 26, -356, f + 6, -362, f + 26, -358], 8, 7)
		"lying":
			b.line([-54, -516, 52, -520], 14, 14)
			Face.ball(b, Vector2(-32, -454), 19, Vector2(0, 0), 5)
			Face.ball(b, Vector2(34, -455), 19, Vector2(1, 0), 5)
			b.line([-52, -360, 52, -361], 8, 8)
	b.line(nose, 7, 9)


## He turns away from their mouths, so he can't hear any more of it.
static func _side(b: Block) -> void:
	b.slab([76, -322, 84, -496, 62, -522, -54, -518, -70, -496, -70, -456, -94, -442, -88, -422, -118, -402, -76, -392, -76, -374, -86, -364, -74, -352, -76, -322], Palette.PAPER, 9)
	Face.stubble(b, Rect2(-66, -386, 96, 44), 15)
	b.line([-68, -486, -40, -478, -12, -462], 14, 12)
	Face.lid(b, Vector2(-44, -444), 28, 6)
	b.line([-78, -360, -56, -358, -40, -344], 7, 8)
	_wool(b, Vector2(26, -428))


static func hands(b: Block, mood: String) -> void:
	match mood:
		"pleased":
			_sleeve(b, [-186, -230, -226, -100, -140, -20])
			Hands.flat(b, Vector2(-96, -8), -0.1, 1.15)
			_sleeve(b, [196, -236, 286, -130, 168, -232])
			_onion(b, Vector2(98, -312), true)
			Hands.fist(b, Vector2(132, -266), -0.5, 1.15, -1)
		"angry":
			_sleeve(b, [-196, -240, -250, -110, -154, -24])
			Hands.fist(b, Vector2(-122, -8), 0.0, 1.3)
			_sleeve(b, [196, -240, 252, -110, 152, -24])
			for s: Array in [[70, 18, 88, 26], [56, 2, 60, 18], [176, 12, 190, 24], [150, 30, 168, 34]]:
				b.line(s, 12, 8, Palette.BRICK)
			Hands.fist(b, Vector2(118, -8), 0.0, 1.3, -1)
		"greedy":
			_sleeve(b, [-150, -220, -216, -100, -130, -16])
			Hands.fist(b, Vector2(-100, -4), 0.0, 1.1)
			_sleeve(b, [206, -216, 234, -80, 196, 0])
			Hands.flat(b, Vector2(176, 20), 0.1, 1.25, 1)
		"suspicious":
			_onion(b, Vector2(0, -2), false)
			_sleeve(b, [196, -226, 280, -220, 166, -366])
			Hands.flat(b, Vector2(148, -386), 2.75, 1.2, -1)
		"hurt":
			_onion(b, Vector2(60, -2), true)
		"lying":
			_onion(b, Vector2(178, 0), false)
			_sleeve(b, [-188, -230, -214, -90, -92, -16])
			_sleeve(b, [188, -230, 214, -90, 100, -18])
			Hands.flat(b, Vector2(-44, 0), 0.0, 1.1, -1)
			Hands.flat(b, Vector2(50, -2), 0.0, 1.1, 1)


static func _sleeve(b: Block, joints: Array) -> void:
	Hands.arm(b, joints, 66, Palette.INK)


static func _onion(b: Block, at: Vector2, bitten: bool) -> void:
	var keep := b.xf
	b.xf = b.xf * Transform2D(0, at)
	b.line([2, -28, 8, -50], 9, 5)
	if bitten:
		b.slab([-14, -31, 4, -34, 30, -24, 36, 0, 18, 19, -16, 18, -26, 6, -12, -2, -20, -12, -8, -20], Palette.BRICK, 8)
		Face.patch(b, [-10, -27, 2, -18, -6, -10, 4, 0, -14, 8, -20, 4, -7, -2, -14, -12, -3, -19], Palette.PAPER)
	else:
		b.blob([-34, -2, -28, -26, 2, -34, 30, -24, 34, 0, 18, 18, -18, 18], Palette.BRICK, 8)
	b.xf = keep
