class_name Ebbe
## Gunner, 44. A slab. Wool in the ears, nose broken twice on one hatch.

const POSE := {
	"pleased": {"tilt": 0.03, "drop": 0, "wide": 1.0, "tall": 1.0, "lean": 0.0},
	"angry": {"tilt": 0.0, "drop": -4, "wide": 1.03, "tall": 1.07, "lean": 0.0},
	"greedy": {"tilt": -0.05, "drop": 30, "wide": 1.02, "tall": 0.88, "lean": 0.08},
	"suspicious": {"tilt": 0.17, "drop": 8, "wide": 1.0, "tall": 0.98, "lean": -0.1},
	"hurt": {"tilt": -0.13, "drop": 34, "wide": 0.93, "tall": 0.84, "lean": -0.04},
	"lying": {"tilt": -0.02, "drop": -10, "wide": 0.97, "tall": 1.04, "lean": 0.03},
}


static func body(b: Block, mood: String) -> void:
	var pose: Dictionary = POSE[mood]
	var keep := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(pose.wide, pose.tall), pose.lean, Vector2.ZERO)
	var coat := [-268, 30, -282, -80, -262, -160, -196, -206, -104, -226, 96, -222, 186, -198, 256, -146, 286, -60, 280, 30]
	b.margin(coat, 11, false)
	var c := b.slab(coat, Palette.INK, 6)
	b.rake(c, 1.45, 24, 4.0, Palette.PAPER, 0.5, 60)
	# sleeves and front seam, cut white out of the black
	b.line([-176, 28, -188, -60, -172, -150], 6, 2, Palette.PAPER)
	b.line([182, 28, 190, -70, 170, -142], 6, 2, Palette.PAPER)
	b.line([10, -118, 22, -60, 14, 26], 6, 5, Palette.PAPER)
	for y in [-88, -44, 2]:
		b.blob([32, y - 9, 46, y - 7, 48, y + 6, 36, y + 10, 28, y], Palette.PAPER, 3)
	# patch, sewn on by himself
	b.slab([-118, -100, -62, -108, -56, -52, -110, -46], Palette.BRICK, 4)
	for s in [[-112, -108, -108, -92], [-90, -112, -88, -96], [-68, -114, -66, -98], [-120, -76, -102, -78], [-66, -76, -48, -80], [-96, -56, -94, -40], [-74, -60, -72, -44]]:
		b.line(s, 3, 3)
	b.xf = keep
	_head(b, mood)
	b.xf = keep * Transform2D(pose.tilt * 0.4, Vector2(0, pose.drop * 0.8))
	# neckcloth he knitted himself, one end longer
	b.slab([-96, -134, -50, -126, -44, -30, -58, -22, -62, -34, -72, -20, -78, -34, -92, -22, -100, -36], Palette.PAPER, 8)
	for y in [-112, -96, -80, -64, -48]:
		b.line([-90, y, -52, y + 6], 3, 5)
	var wrap := [-124, -188, -70, -196, 20, -194, 104, -198, 124, -178, 112, -150, 34, -132, -58, -130, -116, -150]
	b.blob(wrap, Palette.PAPER, 9)
	for i in 17:
		var x := -110.0 + i * 13.4
		var sag := sin((i + 0.5) / 17.0 * PI) * 13.0
		b.line([x, -184 + sag * 0.2, x + 9, -166 + sag * 0.7, x + 6, -148 + sag], 3, 6)
	b.line([-112, -168, -40, -160, 40, -160, 108, -174], 3, 5)
	b.xf = keep


static func _head(b: Block, mood: String) -> void:
	var pose: Dictionary = POSE[mood]
	var keep := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(0, pose.drop)) \
			* Transform2D(0, Vector2(0, -230)) * Transform2D(pose.tilt, Vector2.ZERO) * Transform2D(0, Vector2(0, 230))
	var skull := [-92, -524, -80, -548, -44, -552, -34, -566, -14, -564, -8, -553, 68, -546, 86, -528, 88, -470, 94, -410, 104, -350, 128, -300, 126, -226, 96, -188, 30, -178, -50, -180, -106, -196, -136, -236, -130, -300, -108, -350, -100, -420, -94, -490]
	b.margin(skull, 11)
	# raw wool, pushed in and coming back out
	_wool(b, Vector2(-112, -384), PI, 20, 62)
	_wool(b, Vector2(106, -386), 0.0, 15, 44)
	b.blob(skull, Palette.PAPER, 10)
	# ears, both boxed flat
	b.blob([-92, -416, -114, -424, -124, -396, -118, -362, -98, -350], Palette.PAPER, 5)
	b.line([-102, -404, -112, -392, -106, -370], 3, 2)
	b.blob([90, -412, 108, -418, 116, -392, 112, -366, 98, -352], Palette.PAPER, 5)
	b.line([100, -400, 107, -386, 102, -370], 3, 2)
	# blue chin, shaved last week
	var jaw := Block.curve(Block.pts([-120, -286, -84, -280, -56, -292, 0, -286, 50, -292, 84, -272, 118, -282, 120, -228, 90, -194, 20, -184, -60, -188, -116, -214, -130, -246]))
	b.fill(b.whittle(jaw, true, 16, 4), Palette.BLUE, Block.SLIP_BLUE)
	b.rake(jaw, 1.2, 9, 3.4, Palette.INK, 0.55, 14)
	for i in 46:
		var x := -116.0 + i * 5.1 + b.rng.randf_range(-2, 2)
		var y := -286.0 - 14.0 * sin(i * 0.9) - b.rng.randf_range(0, 14)
		b.line([x, y + 12, x + b.rng.randf_range(-2, 3), y], 3.5, 1.5, Palette.BLUE if i % 3 else Palette.INK)
	# dark side of the head
	b.wedges([-78, -446, -84, -416, -74, -390], [-60, -440, -66, -416, -58, -394], 5, 5)
	b.wedges([-108, -350, -128, -304, -132, -250], [-84, -346, -100, -304, -108, -254], 10, 6)
	b.wedges([84, -540, 88, -470, 94, -410, 104, -350, 126, -296, 120, -226], [40, -520, 62, -466, 78, -410, 76, -350, 82, -292, 78, -230], 30, 9)
	b.wedges([-112, -204, -50, -182, 30, -180, 94, -192], [-100, -232, -46, -208, 30, -206, 86, -220], 20, 7)
	b.wedges([-88, -506, -96, -440], [-72, -504, -80, -440], 7, 4)
	# what is left of his hair
	for i in 9:
		var x := -52.0 + i * 13.0
		b.line([x, -544, x + b.rng.randf_range(-4, 4), -528], 3, 1)
	# powder burn
	for i in 46:
		var a := b.rng.randf() * TAU
		var r := sqrt(b.rng.randf())
		var p := Vector2(66 + cos(a) * 32 * r, -336 + sin(a) * 40 * r)
		var s := b.rng.randf_range(1.6, 4.2)
		b.fill(PackedVector2Array([p + Vector2(-s, 0), p + Vector2(0, -s), p + Vector2(s, 1), p + Vector2(0, s)]), Palette.INK)
	_eyes(b, mood)
	# the nose, left then right then left again
	var nose := Block.pts([-20, -440, 6, -436, 26, -406, 12, -380, 12, -354, 38, -332, 32, -306, 2, -296, -38, -302, -58, -320, -50, -344, -24, -358, -10, -380, -6, -402])
	b.fill(Block.curve(nose, true, 3), Palette.PAPER)
	b.line([6, -438, 28, -406, 13, -380, 13, -354, 40, -332, 34, -306, 18, -298], 6, 9)
	b.line([-22, -436, -8, -402, -12, -380, -26, -358, -54, -344, -60, -320, -40, -302], 3, 8)
	b.line([-40, -302, -26, -312, -2, -296, 12, -310, 30, -302], 8, 8)
	b.wedges([28, -406, 13, -380, 13, -354, 40, -330], [4, -402, -4, -380, -6, -354, 8, -326], 11, 6)
	b.wedges([-56, -314, -30, -302, 4, -296], [-46, -326, -24, -318, 4, -314], 7, 5)
	b.line([-14, -416, 10, -422], 5, 1)
	b.line([-14, -406, 6, -409], 4, 1)
	var lift := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(-2, 8))
	_mouth(b, mood)
	b.xf = lift
	if mood == "angry" or mood == "suspicious":
		b.line([-26, -462, -18, -484], 5, 1.5)
		b.line([16, -460, 12, -486], 5, 1.5)
	else:
		b.line([-56, -492, -10, -498, 44, -490], 3, 4)
		b.line([-40, -512, 0, -518, 34, -510], 2, 3.5)
	b.xf = keep


static func _wool(b: Block, at: Vector2, way: float, count: int, reach: float) -> void:
	# short greasy twists, each with its own idea
	for i in count * 2:
		var a := way + b.rng.randf_range(-1.3, 1.3)
		var far := reach * b.rng.randf_range(0.35, 1.0)
		var root := at + Vector2(cos(way) * -6, sin(a) * 20)
		var tip := root + Vector2.from_angle(a) * far
		var side := (tip - root).orthogonal().normalized() * b.rng.randf_range(-13, 13)
		var t := [root.x, root.y, root.x + (tip.x - root.x) * 0.5 + side.x, root.y + (tip.y - root.y) * 0.5 + side.y,
				tip.x, tip.y, tip.x - side.x * 0.7 - cos(a) * 9, tip.y - side.y * 0.7 - sin(a) * 9]
		b.line(t, 17, 11)
		b.line(t, 11, 6, Palette.PAPER)


static func _eyes(b: Block, mood: String) -> void:
	var l := Vector2(-50, -416)
	var r := Vector2(56, -406)
	match mood:
		"pleased":
			Face.eye(b, l, 44, 18, 0.55, 0.25, Vector2(2, -2), -0.05)
			Face.eye(b, r, 38, 16, 0.6, 0.2, Vector2(-1, -2), 0.1)
			Face.brow(b, [-92, -440, -58, -458, -18, -446], 10, 15, 8)
			Face.brow(b, [22, -438, 54, -448, 86, -426], 15, 9, 7)
			b.line([-82, -398, -58, -392, -32, -398], 2, 3.5)
			b.line([36, -390, 58, -386, 78, -394], 3.5, 2)
		"angry":
			# goes still and stares
			Face.eye(b, l, 48, 22, 0.75, 0.75, Vector2(3, 0), 0.0, 5)
			Face.eye(b, r, 42, 20, 0.75, 0.75, Vector2(-2, 0), 0.0, 5)
			Face.brow(b, [-98, -438, -56, -442, -12, -434], 17, 22, 9)
			Face.brow(b, [14, -432, 50, -438, 92, -430], 22, 15, 8)
			b.line([-80, -390, -52, -382, -28, -392], 3, 5)
			b.line([36, -380, 58, -374, 80, -384], 4, 2)
		"greedy":
			# can't take his eyes off it
			Face.eye(b, l, 48, 22, 0.3, 0.95, Vector2(6, 11), 0.0, 9)
			Face.eye(b, r, 42, 20, 0.3, 0.95, Vector2(-2, 11), 0.0, 9)
			Face.brow(b, [-98, -444, -56, -454, -14, -440], 12, 19, 8)
			Face.brow(b, [16, -438, 52, -448, 90, -430], 19, 12, 7)
			b.line([-78, -384, -50, -376, -24, -388], 3, 4)
		"suspicious":
			# watches your mouth
			Face.eye(b, l, 46, 20, 0.7, 0.7, Vector2(-9, 5), 0.06, 6)
			Face.eye(b, r, 40, 18, 0.7, 0.7, Vector2(-13, 5), 0.0, 6)
			Face.brow(b, [-98, -442, -58, -464, -16, -452], 13, 18, 8)
			Face.brow(b, [18, -444, 52, -448, 90, -436], 18, 11, 7)
			b.line([-80, -396, -56, -390, -30, -398], 3, 4)
		"hurt":
			# won't look up
			Face.eye(b, l, 46, 20, 0.12, 0.75, Vector2(-4, 10), 0.0, 8)
			Face.eye(b, r, 40, 18, 0.1, 0.75, Vector2(-5, 9), 0.05, 8)
			Face.brow(b, [-96, -434, -58, -446, -16, -448], 10, 14, 8)
			Face.brow(b, [20, -446, 52, -442, 90, -424], 14, 9, 7)
			b.line([-82, -388, -52, -380, -30, -390], 3, 5)
			b.line([-78, -376, -54, -370, -36, -378], 2, 3)
			b.line([36, -382, 58, -375, 78, -384], 5, 2)
		"lying":
			# nobody home
			Face.eye(b, l, 46, 18, 0.4, 0.45, Vector2(0, 0), 0.0, 6)
			Face.eye(b, r, 40, 16, 0.4, 0.45, Vector2(0, 0), 0.0, 6)
			Face.brow(b, [-94, -446, -56, -450, -18, -447], 11, 14, 8)
			Face.brow(b, [20, -445, 54, -447, 88, -438], 14, 10, 7)


static func _mouth(b: Block, mood: String) -> void:
	match mood:
		"pleased":
			b.line([-62, -268, -44, -258, 0, -252, 44, -260, 58, -276], 4, 7)
			b.line([-70, -276, -60, -262], 5, 2)
			b.line([-20, -236, 6, -232, 26, -238], 2, 4)
			b.line([64, -290, 70, -270, 62, -254], 2, 4)
		"angry":
			# jaw shut, bottom teeth out
			b.line([-60, -262, -30, -256, 10, -258, 58, -264], 8, 9)
			for x in [-34, -18, 16, 32]:
				b.slab([x - 7, -258, x + 7, -259, x + 5, -272, x - 6, -270], Palette.PAPER, 4)
			b.line([-70, -276, -74, -244, -58, -226], 3, 6)
			b.line([66, -278, 74, -246, 60, -228], 3, 6)
			b.line([-20, -238, 4, -232, 24, -238], 3, 4)
		"greedy":
			# chews on nothing
			b.line([-40, -256, -14, -262, 14, -254, 44, -262], 8, 7)
			b.line([-52, -272, -58, -250, -46, -236], 3, 5)
			b.line([52, -276, 62, -256, 52, -238], 3, 5)
			b.line([-18, -240, 6, -234, 26, -242], 3, 4)
		"suspicious":
			b.line([-48, -262, -10, -264, 30, -258, 52, -244], 4, 7)
			b.line([50, -262, 62, -246, 56, -232], 2, 4)
			b.line([-22, -240, 4, -238, 20, -240], 2, 4)
		"hurt":
			b.line([-54, -240, -30, -256, 4, -262, 34, -256, 52, -238], 5, 6)
			b.line([-26, -238, 2, -244, 24, -238], 2, 4)
			b.line([-18, -226, 4, -230, 20, -224], 2, 3)
			b.line([-60, -254, -66, -234], 4, 1.5)
		"lying":
			b.line([-44, -254, 0, -255, 42, -253], 6, 7)
			b.line([-14, -238, 14, -237], 3, 3)
	# folds beside the mouth
	b.line([-46, -300, -70, -284, -78, -262], 2, 4)


static func hands(b: Block, mood: String) -> void:
	match mood:
		"pleased":
			# palm on the wood, feeling for the tick
			_sleeve(b, [[-276, -60, 40], [-236, -8, 38], [-156, -8, 28]])
			Hands.flat(b, "ebbe", Vector2(-112, 6), -0.9, 1)
			_sleeve(b, [[280, -70, 40], [256, -10, 38], [180, -30, 28]])
			_onion(b, Vector2(106, -60), false)
			Hands.fist(b, "ebbe", Vector2(142, -28), 0.05, 1)
		"angry":
			# that was the onion
			_sleeve(b, [[-284, -80, 42], [-250, -14, 40], [-168, -26, 30]])
			Hands.fist(b, "ebbe", Vector2(-128, -22), -0.1, -1)
			_sleeve(b, [[288, -90, 42], [262, -30, 40], [182, -52, 30]])
			for bit in [[80, -100, 0.4], [60, -58, 1.4], [108, -118, 2.2], [54, 14, 0.2], [100, 26, 2.8], [34, -20, 1.0], [20, 22, 2.0]]:
				var v := Vector2.from_angle(bit[2]) * 17.0
				var c := Vector2(bit[0], bit[1])
				b.slab([c.x - v.x, c.y - v.y, c.x + v.y * 0.6, c.y - v.x * 0.6, c.x + v.x, c.y + v.y, c.x - v.y * 0.2, c.y + v.x * 0.2], Palette.BRICK, 4)
			Hands.fist(b, "ebbe", Vector2(142, -48), 0.1, 1)
		"greedy":
			# one arm already round it
			_sleeve(b, [[-270, -90, 42], [-246, 10, 44], [-120, 52, 30]])
			Hands.flat(b, "ebbe", Vector2(-76, 58), -1.25, 1)
			_onion(b, Vector2(150, 0), true)
		"suspicious":
			# cups the ear, wool and all
			_onion(b, Vector2(-120, -8), true)
			_sleeve(b, [[176, -150, 46], [282, -92, 50], [268, -190, 38], [214, -286, 28]])
			Hands.open(b, "ebbe", Vector2(186, -334), -0.5, 1, 0.04)
		"hurt":
			# hands under the table, onion left where it was
			_onion(b, Vector2(96, 4), true)
		"lying":
			# both hands flat, very still
			_sleeve(b, [[-272, -70, 40], [-240, -14, 38], [-170, -6, 28]])
			Hands.flat(b, "ebbe", Vector2(-126, 6), -0.45, 1)
			_sleeve(b, [[276, -70, 40], [246, -14, 38], [170, -8, 28]])
			Hands.flat(b, "ebbe", Vector2(126, 8), 0.35, -1)


static func _sleeve(b: Block, joints: Array) -> void:
	Hands.arm(b, joints, Palette.INK)


static func _onion(b: Block, at: Vector2, set_down: bool) -> void:
	var keep := b.xf
	b.xf = b.xf * Transform2D(0.5 if set_down else 0.0, at)
	if set_down:
		b.fill(b.whittle(Block.pts([-40, 22, 20, 30, 74, 12, 60, -6, 0, 10]), true, 10, 2), Palette.INK)
	# red onion, one bite down
	b.line([-6, -40, -10, -64, -26, -78], 9, 3)
	b.line([2, -40, 6, -62, 16, -74], 8, 3)
	b.blob([-26, -30, -4, -44, 14, -34, 32, -26, 42, -4, 36, 28, 10, 42, -22, 38, -42, 18, -40, -8], Palette.BRICK, 7)
	b.line([4, -36, 20, -4, 12, 36], 3, 5)
	b.line([14, -32, 34, -2, 26, 28], 3, 5)
	for x in [-4, 4, 12]:
		b.line([x, 42, x - 3 + b.rng.randf_range(0, 6), 52], 3, 1)
	# rings where he bit it
	b.blob([-48, -24, -22, -38, -6, -14, -4, 12, -22, 32, -46, 24, -54, 0], Palette.PAPER, 6)
	b.line([-20, -24, -14, 0, -22, 22], 4, 4)
	b.line([-32, -18, -28, 0, -34, 14], 4, 3)
	b.xf = keep
