class_name Nan
## Cook, 61. A dumpling with arms. One white eye, one ear a goose had the top
## of, one tooth, one pan.

const HEAD := {
	"pleased": [0, -4, -0.05], "angry": [26, -6, 0.1], "greedy": [18, 18, 0.1],
	"suspicious": [-16, 14, -0.17], "hurt": [0, 34, 0.04], "lying": [-10, 0, 0.08],
}


static func body(b: Block, mood: String) -> void:
	var keep := b.xf
	if mood != "angry" and mood != "hurt":
		b.xf = keep * Transform2D(-0.2, Vector2(-206, -290))
		_pan(b)
		b.xf = keep
	if mood == "hurt":
		b.xf = keep * Transform2D(0, Vector2(0.96, 0.92), 0, Vector2.ZERO)
	Face.patch(b, [-248, 24, -274, -104, -238, -220, -126, -290, 0, -306, 118, -294, 230, -228, 272, -112, 244, 24], Palette.BRICK, true)
	b.slab([-112, 30, -86, -232, 80, -236, 108, 30], Palette.PAPER, 8)
	# nine years of stew
	for s: Array in [[-56, -120, 17], [-34, -96, 10], [44, -160, 12]]:
		Face.dot(b, Vector2(s[0], s[1]), s[2], Palette.BRICK)
	b.xf = keep
	var h: Array = HEAD[mood]
	b.xf = keep * Transform2D(h[2], Vector2(h[0], h[1] - 270)) * Transform2D(0, Vector2(0, 270))
	_head(b, mood)
	b.xf = keep


## Pan with its middle at the origin and the handle up.
static func _pan(b: Block) -> void:
	b.line([0, -40, 4, -132], 24, 20)
	Face.dot(b, Vector2(4, -124), 5, Palette.PAPER)
	Face.patch(b, [-60, 0, -44, -44, 0, -60, 44, -44, 60, 0, 44, 44, 0, 60, -44, 44], Palette.INK, true)
	var rim := PackedVector2Array()
	for i in 15:
		rim.append(Vector2.from_angle(i * TAU / 18.0 + 2.6) * 45.0)
	b.cut(rim, 4, 7, Palette.PAPER)


static func _head(b: Block, mood: String) -> void:
	var f: float = {"angry": 18, "greedy": 14, "suspicious": -16, "lying": 10}.get(mood, 0)
	b.blob([-122, -346, -152, -352, -154, -318, -124, -306], Palette.PAPER, 8)
	# the goose's half
	b.slab([116, -352, 142, -340, 134, -328, 152, -322, 142, -300, 118, -304], Palette.PAPER, 8)
	b.blob([-108, -268, -134, -330, -108, -390, 0, -406, 106, -390, 132, -332, 110, -268, 0, -244], Palette.PAPER, 9)
	Face.patch(b, [-128, -352, -108, -414, -52, -446, 48, -448, 108, -414, 126, -354, 58, -378, 0, -384, -62, -376], Palette.INK, true)
	b.blob([58, -438, 82, -482, 112, -474, 94, -434, 132, -444, 138, -416, 90, -412], Palette.INK, 6)
	for d: Array in [[-82, -398], [-36, -419], [12, -404], [54, -424], [88, -390]]:
		Face.dot(b, Vector2(d[0], d[1]), 6.5, Palette.PAPER)
	Face.dot(b, Vector2(-88 + f * 0.6, -300), 14, Palette.BRICK)
	Face.dot(b, Vector2(86 + f * 0.6, -302), 14, Palette.BRICK)
	var l := Vector2(-44 + f, -338)
	var r := Vector2(46 + f, -340)
	match mood:
		"pleased":
			Face.lid(b, l, 32, -12)
			Face.lid(b, r, 32, -12)
			Face.gob(b, [-62, -290, 0, -282, 64, -294, 44, -262, 0, -252, -42, -260], [[-28, -286, 17, 14], [18, -286, 15, 12]])
		"angry":
			Face.ball(b, l, 12, Vector2.ZERO, 0)
			Face.bead(b, r, 9)
			b.line([l.x - 34, -374, l.x + 30, -350], 13, 17)
			b.line([r.x - 28, -350, r.x + 36, -378], 17, 13)
			Face.gob(b, [f - 58, -286, f, -298, f + 60, -290, f + 66, -258, f + 40, -226, f, -218, f - 40, -226, f - 64, -258], [[f + 14, -292, 20, 20]])
			Face.patch(b, [f - 36, -232, f - 10, -252, f + 22, -248, f + 36, -230, f, -222], Palette.BRICK, true)
		"greedy":
			Face.ball(b, l, 14, Vector2.ZERO, 0)
			Face.ball(b, r, 15, Vector2(6, 7), 8)
			b.line([f - 46, -284, f, -272, f + 50, -288], 8, 9)
			b.blob([f + 16, -278, f + 46, -288, f + 56, -262, f + 38, -250, f + 20, -258], Palette.BRICK, 6)
		"suspicious":
			Face.lid(b, l, 30, 1)
			Face.ball(b, r + Vector2(0, -4), 23, Vector2(-10, 2), 8)
			b.line([l.x - 22, -356, l.x + 24, -350], 12, 12)
			b.line([f - 34, -272, f - 10, -280, f + 14, -272, f + 34, -280], 8, 8)
		"hurt":
			Face.lid(b, l + Vector2(0, 4), 30, 9)
			Face.lid(b, r + Vector2(0, 4), 30, 9)
			b.line([l.x - 26, -350, l.x + 20, -366], 7, 9)
			b.line([r.x - 20, -366, r.x + 26, -352], 9, 7)
			b.line([-24, -268, 0, -278, 26, -266], 8, 8)
		"lying":
			Face.ball(b, l, 14, Vector2.ZERO, 0)
			Face.ball(b, r, 15, Vector2(5, -8), 7)
			# whistling
			Face.dot(b, Vector2(f + 24, -274), 12)
			b.line([f + 44, -280, f + 58, -288], 6, 4)
			b.line([f + 45, -268, f + 62, -266], 6, 4)
	b.blob([f - 18, -324, f, -342, f + 20, -326, f + 22, -304, f, -294, f - 20, -304], Palette.PAPER, 7)


static func hands(b: Block, mood: String) -> void:
	var keep := b.xf
	match mood:
		"pleased":
			_arm(b, [-206, -196, -246, -112, -80, -92, 60, -84], 0.42)
			_arm(b, [204, -196, 250, -100, 90, -76, -70, -68], 0.42)
			Hands.fist(b, Vector2(-84, -68), 0.1, 1.1, -1)
		"angry":
			_arm(b, [-208, -200, -262, -100, -168, -20], 0.45)
			Hands.fist(b, Vector2(-138, -4), 0.0, 1.25)
			b.xf = keep * Transform2D(3.1, Vector2(232, -462))
			_pan(b)
			b.xf = keep
			_arm(b, [204, -200, 300, -200, 244, -312], 0.42)
			Hands.fist(b, Vector2(234, -330), -0.2, 1.1, -1)
		"greedy":
			_arm(b, [-204, -196, -262, -96, -150, -84], 0.45)
			Hands.fist(b, Vector2(-120, -84), 0.1, 1.1)
			_arm(b, [204, -196, 262, -90, 164, 10], 0.45)
			Hands.beg(b, Vector2(118, 20), 0.0, 1.3, -1)
		"suspicious":
			_arm(b, [-206, -196, -254, -70, -110, -18], 0.45)
			Hands.flat(b, Vector2(-76, -10), 0.0, 1.1)
			_arm(b, [204, -196, 254, -74, 118, -186], 0.42)
			Hands.fist(b, Vector2(94, -218), -0.5, 1.15, -1)
		"hurt":
			# hugging it
			b.xf = keep * Transform2D(0.42, Vector2(1.35, 1.35), 0, Vector2(-6, -112))
			_pan(b)
			b.xf = keep
			_arm(b, [-200, -176, -250, -60, -96, -46], 0.45)
			_arm(b, [198, -176, 246, -100, 104, -96], 0.45)
			Hands.fist(b, Vector2(-70, -48), -0.2, 1.1, -1)
			Hands.fist(b, Vector2(76, -98), 0.2, 1.1)
		"lying":
			_arm(b, [204, -196, 256, -90, 150, -66], 0.45)
			Hands.fist(b, Vector2(122, -72), 0.0, 1.1, -1)
			_arm(b, [-206, -196, -258, -70, -128, -16], 0.45)
			# her own dice
			b.slab([-66, -4, -36, -8, -32, 22, -62, 26], Palette.PAPER, 7)
			Face.dot(b, Vector2(-49, 9), 5)
			Hands.flat(b, Vector2(-96, 0), 0.0, 1.2, 1)


## Rolled sleeve down to the elbow, then bare.
static func _arm(b: Block, joints: Array, roll: float) -> void:
	Hands.arm(b, joints, 50, Palette.PAPER)
	var p := Block.curve(Block.pts(joints), false, 6)
	var upto := maxi(int(p.size() * roll), 3)
	var sleeve := []
	for i in range(0, upto, 2):
		sleeve.append_array([p[i].x, p[i].y])
	Hands.sleeve(b, sleeve, 78)
