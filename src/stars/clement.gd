class_name Clement
## Lookout, 19. All neck and nose under a judge's wig that doesn't fit.

const POSE := {
	"pleased": {"tilt": 0.1, "drop": -8, "wig": 0.03, "wide": 1.0, "tall": 1.0, "lean": 0.05, "aside": -16},
	"angry": {"tilt": 0.26, "drop": -4, "wig": 0.1, "wide": 0.95, "tall": 1.12, "lean": 0.0, "aside": 0},
	"greedy": {"tilt": -0.16, "drop": 20, "wig": -0.03, "wide": 1.0, "tall": 0.88, "lean": 0.12, "aside": -24},
	"suspicious": {"tilt": 0.14, "drop": 6, "wig": -0.05, "wide": 0.92, "tall": 1.02, "lean": -0.12, "aside": -22},
	"hurt": {"tilt": 0.06, "drop": 44, "wig": 0.16, "wide": 0.94, "tall": 0.84, "lean": 0.0, "aside": -10},
	"lying": {"tilt": -0.05, "drop": -10, "wig": -0.12, "wide": 1.0, "tall": 1.06, "lean": -0.04, "aside": 0},
}


static func body(b: Block, mood: String) -> void:
	var pose: Dictionary = POSE[mood]
	var keep := b.xf
	var neck := keep * Transform2D(0, Vector2(0, pose.drop)) \
			* Transform2D(0, Vector2(0, -190)) * Transform2D(pose.tilt, Vector2.ZERO) * Transform2D(0, Vector2(0, 190))
	# the back of the wig hangs behind him
	b.xf = neck * _wig_slip(pose.wig)
	_wig_back(b)
	b.xf = keep * Transform2D(0, Vector2(pose.wide, pose.tall), pose.lean, Vector2.ZERO)
	_coat(b)
	b.xf = keep * Transform2D(0, Vector2(1, 1), pose.lean, Vector2(0, pose.drop * 0.6)) \
			* Transform2D(0, Vector2(0, -130)) * Transform2D(pose.tilt * 0.7, Vector2.ZERO) * Transform2D(0, Vector2(0, 130))
	# a long neck with a lump in it
	b.blob([-36, -286, 34, -286, 36, -220, 50, -150, 34, -110, -34, -112, -48, -152, -34, -196, -52, -216, -36, -234], Palette.PAPER, 8)
	b.wedges([34, -276, 36, -220, 48, -150], [6, -270, 10, -216, 18, -150], 14, 7)
	b.line([-14, -190, -18, -140], 3, 4)
	# neckcloth, tied by someone in a hurry
	b.blob([-64, -150, -10, -132, 54, -152, 70, -124, 20, -98, -40, -100, -74, -122], Palette.PAPER, 7)
	b.blob([-20, -112, 4, -118, 18, -92, 30, -30, 6, -40, -14, -18, -26, -66], Palette.PAPER, 7)
	b.line([-6, -104, 0, -50], 3, 4)
	b.line([-50, -130, -14, -116], 3, 4)
	b.line([46, -134, 14, -114], 3, 5)
	# looks over his shoulder when he thinks they're talking about him
	var head := neck * Transform2D(0, Vector2(-1 if mood == "suspicious" else 1, 1), 0, Vector2.ZERO)
	b.xf = head
	if mood == "angry":
		_side(b)
	else:
		_face(b, mood)
	b.xf = neck * _wig_slip(pose.wig)
	_wig_front(b)
	if mood != "angry":
		b.xf = head * Transform2D(0, Vector2(pose.aside * 1.3, 0))
		_nose(b)
	b.xf = keep


## The wig turns on the crown of his head.
static func _wig_slip(turn: float) -> Transform2D:
	return Transform2D(0, Vector2(4, -470)) * Transform2D(turn, Vector2(turn * 60, absf(turn) * 40)) * Transform2D(0, Vector2(0, 470))


static func _coat(b: Block) -> void:
	# cut for a man twice as wide
	var coat := [-196, 30, -214, -40, -196, -108, -128, -138, -56, -152, 60, -154, 132, -136, 190, -96, 206, -30, 198, 30]
	b.margin(coat, 11, false)
	var c := b.slab(coat, Palette.BLUE, 9)
	b.fill(b.whittle(Block.pts([206, -30, 190, -96, 160, -118, 176, -70, 168, -20, 184, 28, 200, 28]), true, 14, 2.5), Palette.INK)
	for fold in [[134, -124, 146, -70, 138, -10], [-136, -124, -162, -76, -156, -20], [-176, -106, -194, -60, -192, -10]]:
		b.line(fold, 9, 1)
	b.chips(c, 10, 5, Palette.INK)
	b.slab([-60, -152, -24, -110, -18, 30, -88, 30, -112, -60, -92, -78, -118, -104], Palette.BLUE, 7)
	b.slab([62, -154, 30, -106, 26, 30, 92, 30, 112, -66, 88, -80, 116, -112], Palette.BLUE, 7)
	b.rake(Block.pts([-60, -140, -28, -106, -22, 24, -80, 24, -104, -58]), 1.0, 13, 5, Palette.INK, 0.8, 30)
	# buttons: three kinds, one gone
	b.blob([-56, -62, -44, -68, -36, -58, -44, -48, -56, -50], Palette.PAPER, 5)
	b.slab([-60, -26, -44, -28, -42, -12, -58, -10], Palette.BRICK, 5)
	b.line([48, -60, 58, -50], 3, 3)
	b.line([58, -62, 50, -48], 3, 3)
	b.blob([54, -24, 66, -28, 72, -16, 62, -8, 52, -12], Palette.PAPER, 5)


static func _wig_back(b: Block) -> void:
	var shape := [-132, -470, -112, -528, -70, -548, -28, -520, 6, -528, 44, -562, 92, -552, 122, -504, 134, -440, 160, -390, 158, -330, 180, -276, 170, -212, 178, -160, 134, -120, 60, -110, -40, -110, -116, -124, -158, -160, -152, -210, -120, -254, -74, -270, -62, -330, -76, -390, -132, -416]
	b.margin(shape, 11)
	var inside := b.blob(shape, Palette.INK, 10)
	b.rake(inside, 1.5, 17, 5, Palette.PAPER, 0.75, 60)


static func _face(b: Block, mood: String) -> void:
	# narrow, and it runs out before the chin
	var skull := [-72, -458, 0, -476, 70, -456, 84, -400, 74, -340, 58, -292, 34, -260, 4, -250, -22, -258, -44, -286, -64, -330, -78, -396]
	b.blob(skull, Palette.PAPER, 9)
	b.fill(b.whittle(Block.pts([84, -410, 76, -340, 58, -290, 32, -258, 20, -254, 40, -284, 58, -330, 66, -390]), true, 12, 2), Palette.INK)
	b.wedges([66, -390, 58, -332, 42, -288], [44, -386, 40, -334, 28, -296], 9, 5)
	# spots
	for p in [[-34, -318], [-24, -306], [-40, -304], [42, -352], [30, -340], [-14, -290], [36, -324]]:
		b.fill(b.whittle(Block.curve(Block.pts([p[0] - 5, p[1], p[0], p[1] - 5, p[0] + 5, p[1], p[0], p[1] + 5])), true, 5, 1), Palette.BRICK, Block.SLIP_RED * 0.5)
	b.face_aside(POSE[mood].aside, 96)
	_eyes(b, mood)
	_mouth(b, mood)
	b.face_front()


## Side on, nose in the air, eyes shut.
static func _side(b: Block) -> void:
	var skull := [-66, -458, 0, -476, 70, -456, 84, -400, 78, -330, 60, -280, 40, -240, -6, -236, -34, -250, -56, -256, -68, -272, -62, -286, -80, -298, -84, -312, -122, -322, -180, -318, -166, -346, -132, -378, -92, -398, -82, -412, -88, -432]
	b.blob(skull, Palette.PAPER, 9)
	b.fill(b.whittle(Block.pts([84, -410, 78, -330, 60, -280, 40, -240, 14, -240, 34, -284, 44, -330, 52, -400]), true, 12, 2), Palette.INK)
	b.wedges([52, -400, 44, -330, 32, -284], [22, -396, 18, -334, 10, -290], 9, 6)
	b.wedges([-172, -320, -126, -322, -88, -312], [-150, -342, -118, -340, -84, -330], 9, 8)
	b.line([-96, -318, -88, -332, -72, -330, -66, -314], 7, 3)
	b.line([-126, -368, -112, -350], 5, 1)
	for p in [[-34, -318], [-22, -306], [-42, -304], [-6, -322], [-16, -290]]:
		b.fill(b.whittle(Block.curve(Block.pts([p[0] - 5, p[1], p[0], p[1] - 5, p[0] + 5, p[1], p[0], p[1] + 5])), true, 5, 1), Palette.BRICK, Block.SLIP_RED * 0.5)
	b.line([-68, -396, -50, -386, -24, -392], 5, 8)
	b.line([-60, -388, -66, -379], 3, 1)
	b.line([-46, -386, -48, -376], 3, 1)
	Face.brow(b, [-82, -426, -54, -446, -18, -430], 9, 5, 6, 7)
	b.line([-62, -374, -44, -368, -26, -374], 2, 4)
	# still talking
	Face.gob(b, [-86, -296, -58, -300, -36, -290, -38, -274, -56, -266, -76, -272], [], 6)
	b.slab([-88, -300, -72, -302, -72, -284, -84, -285], Palette.PAPER, 4)
	b.slab([-70, -302, -57, -301, -59, -286, -69, -285], Palette.PAPER, 4)
	b.line([-26, -304, -20, -282, -28, -264], 2, 5)
	b.fill(Block.curve(Block.pts([-181, -321, -172, -306, -176, -292, -186, -292, -190, -305])), Palette.BLUE)
	b.edge(Block.curve(Block.pts([-181, -321, -172, -306, -176, -292, -186, -292, -190, -305])), 4)


static func _nose(b: Block) -> void:
	# a beak: broken once, sharp at the end, and it drips
	var n := Block.pts([-10, -414, 12, -404, 17, -362, 20, -326, 6, -304, -26, -302, -46, -314, -84, -306, -132, -290, -120, -314, -92, -350, -72, -376, -44, -388, -26, -396])
	for part: PackedVector2Array in Geometry2D.intersect_polygons(Geometry2D.offset_polygon(n, 9)[0], Block.pts([-260, -460, -62, -460, -62, -240, -260, -240])):
		b.fill(part, Palette.PAPER)
	b.fill(n, Palette.PAPER)
	b.cut(b.whittle(Block.pts([-12, -414, -26, -396, -46, -389, -74, -377, -94, -350, -122, -314, -134, -289]), false, 14, 1), 4, 8)
	b.cut(b.whittle(Block.pts([-134, -289, -84, -305, -46, -313]), false, 14, 1), 8, 7)
	b.line([-46, -313, -26, -300, 6, -302, 21, -324, 14, -342], 8, 3)
	b.line([-36, -316, -24, -323, -12, -318], 6, 4)
	b.wedges([-126, -293, -84, -306, -48, -314], [-112, -314, -78, -328, -50, -332], 8, 9)
	b.line([-70, -368, -58, -352], 4, 1)
	b.fill(Block.curve(Block.pts([-135, -293, -126, -276, -130, -262, -141, -262, -145, -276])), Palette.BLUE)
	b.edge(Block.curve(Block.pts([-135, -293, -126, -276, -130, -262, -141, -262, -145, -276])), 4)


static func _eyes(b: Block, mood: String) -> void:
	# one sits higher and is bigger
	var l := Vector2(-42, -410)
	var r := Vector2(44, -404)
	match mood:
		"pleased":
			Face.eye(b, l, 40, 24, 0.75, 0.15, Vector2(-3, -7), 0.0, 7)
			Face.eye(b, r, 48, 28, 0.75, 0.15, Vector2(-5, -9), 0.05, 7)
			Face.brow(b, [-66, -440, -42, -456, -18, -448], 4, 7, 5, 6)
			Face.brow(b, [20, -444, 46, -458, 74, -438], 7, 4, 5, 6)
		"angry":
			# brows shoot up, eyes shut, talks down his nose
			b.line([-62, -402, -44, -396, -22, -402], 5, 7)
			b.line([22, -396, 46, -389, 70, -398], 7, 5)
			b.line([-58, -396, -64, -388], 3, 1)
			b.line([66, -394, 73, -386], 3, 1)
			Face.brow(b, [-70, -438, -44, -450, -18, -436], 5, 9, 6, 7)
			Face.brow(b, [18, -434, 48, -452, 78, -436], 9, 5, 6, 7)
		"greedy":
			Face.eye(b, l, 42, 28, 1.0, 0.7, Vector2(-2, 10), 0.0, 8)
			Face.eye(b, r, 52, 32, 1.0, 0.7, Vector2(-8, 12), 0.0, 9)
			Face.brow(b, [-68, -444, -42, -456, -16, -440], 4, 7, 5, 6)
			Face.brow(b, [18, -442, 46, -460, 76, -444], 7, 4, 5, 6)
		"suspicious":
			Face.eye(b, l, 40, 20, 0.35, 0.3, Vector2(-11, 0), 0.05, 7)
			Face.eye(b, r, 48, 24, 0.4, 0.35, Vector2(-14, 0), 0.0, 7)
			Face.brow(b, [-70, -430, -42, -430, -14, -422], 6, 10, 6, 7)
			Face.brow(b, [16, -424, 46, -436, 76, -430], 10, 5, 6, 7)
		"hurt":
			Face.eye(b, l, 40, 24, 0.65, 0.7, Vector2(3, 8), -0.26, 7)
			Face.eye(b, r, 48, 28, 0.65, 0.7, Vector2(-4, 9), 0.26, 8)
			Face.brow(b, [-70, -432, -44, -448, -16, -464], 4, 7, 5, 6)
			Face.brow(b, [18, -464, 46, -448, 76, -430], 7, 4, 5, 6)
			# he does cry
			b.blob([56, -384, 64, -370, 60, -358, 50, -360, 50, -372], Palette.BLUE, 4)
		"lying":
			# doesn't blink
			Face.eye(b, l, 44, 28, 1.0, 0.8, Vector2(1, 0), 0.0, 6)
			Face.eye(b, r, 54, 32, 1.0, 0.8, Vector2(-3, 0), 0.0, 6)
			Face.brow(b, [-68, -452, -42, -464, -18, -458], 4, 7, 5, 6)
			Face.brow(b, [20, -458, 46, -470, 74, -452], 7, 4, 5, 6)
	b.line([l.x - 14, l.y + 22, l.x + 2, l.y + 26, l.x + 16, l.y + 21], 2, 3)
	b.line([r.x - 16, r.y + 26, r.x + 2, r.y + 30, r.x + 20, r.y + 24], 2, 4)


static func _mouth(b: Block, mood: String) -> void:
	# two front teeth that stay out whatever the rest does
	var teeth := func(x: float, y: float, d: float) -> void:
		b.slab([x - 13, y, x, y - 1, x + 1, y + d, x - 11, y + d - 2], Palette.PAPER, 4)
		b.slab([x + 2, y - 1, x + 15, y, x + 13, y + d + 3, x + 3, y + d + 2], Palette.PAPER, 4)
	match mood:
		"pleased":
			Face.gob(b, [-34, -308, -8, -300, 24, -302, 46, -316, 36, -288, 12, -276, -16, -284], [], 6)
			teeth.call(0, -301, 15)
			b.line([50, -326, 48, -308], 4, 2)
		"angry":
			Face.gob(b, [-24, -286, -14, -304, 14, -306, 34, -294, 38, -276, 10, -270, -16, -272], [[-10, 11, 8, false], [22, 12, 8, false]], 6)
			teeth.call(6, -304, 13)
		"greedy":
			# bites his lip
			b.line([-30, -296, 0, -290, 30, -294, 48, -308], 6, 6)
			teeth.call(4, -292, 15)
			b.line([-16, -274, 6, -268, 28, -278], 6, 4)
			b.line([52, -318, 52, -300], 4, 2)
		"suspicious":
			b.line([-26, -292, 0, -298, 30, -290, 42, -298], 4, 7)
			teeth.call(4, -296, 11)
		"hurt":
			b.line([-28, -278, -8, -294, 16, -296, 40, -276], 5, 7)
			teeth.call(5, -294, 12)
			b.line([-10, -268, 8, -272, 24, -266], 2, 4)
		"lying":
			# every tooth he owns
			Face.gob(b, [-44, -312, -10, -306, 24, -307, 58, -326, 48, -290, 18, -272, -14, -276, -36, -292],
				[[-28, 11, 16, true], [-15, 11, 18, true], [28, 12, 19, true], [41, 11, 17, true], [-10, 12, 8, false], [4, 12, 8, false], [18, 12, 8, false]], 6)
			teeth.call(6, -308, 22)
			b.line([62, -338, 62, -316], 5, 2)
			b.line([-50, -322, -44, -304], 5, 2)


static func _wig_front(b: Block) -> void:
	# two hills with a ditch, sliding off
	var top := [-126, -452, -124, -506, -94, -540, -56, -536, -22, -506, 6, -512, 40, -554, 86, -548, 116, -508, 132, -452, 130, -410, 100, -412, 88, -452, 44, -478, -6, -466, -58, -476, -92, -446, -102, -404, -132, -410]
	b.blob(top, Palette.PAPER, 9)
	# combed ridges up over each hill
	for c in [[-108, -424, -112, -490, -78, -522], [-98, -436, -96, -482, -62, -514], [-78, -466, -68, -490, -44, -506], [-54, -482, -44, -494, -26, -502], [4, -474, 14, -494, 40, -526], [26, -484, 42, -504, 70, -530], [54, -480, 70, -498, 92, -518], [72, -450, 90, -470, 104, -492], [98, -422, 110, -446, 116, -472]]:
		b.line(c, 7, 1.5)
	b.line([-20, -504, -14, -480, -18, -456], 8, 3)
	# sausage curls down both sides, none the same
	var left := [[-104, -240, 34], [-122, -194, 36], [-112, -148, 32]]
	var right := [[132, -388, 32], [138, -342, 34], [128, -294, 34], [146, -250, 38], [132, -202, 34], [144, -160, 28]]
	for c: Array in left + right:
		_curl(b, Vector2(c[0], c[1]), c[2])


static func _curl(b: Block, at: Vector2, r: float) -> void:
	var p := []
	for i in 9:
		var a := i * TAU / 9.0
		var k := r * b.rng.randf_range(0.9, 1.08)
		p.append(at.x + cos(a) * k * 1.12)
		p.append(at.y + sin(a) * k * 0.78)
	b.blob(p, Palette.PAPER, 8)
	var spin := []
	for i in 8:
		var a := 0.4 + i * 0.95
		var k := r * (0.68 - i * 0.075)
		spin.append(at.x + cos(a) * k * 1.12)
		spin.append(at.y + sin(a) * k * 0.78)
	b.line(spin, 7, 3)
	b.wedges([at.x - r * 0.7, at.y + r * 0.5, at.x + r * 0.7, at.y + r * 0.5], [at.x - r * 0.5, at.y + r * 0.2, at.x + r * 0.6, at.y + r * 0.2], 4, 5)


static func hands(b: Block, mood: String) -> void:
	match mood:
		"pleased":
			_edge_hand(b, -128)
			# pats the curls
			_up(b, [[150, -96, 44], [246, -52, 46], [214, -146, 30]])
			Hands.droop(b, Vector2(208, -196), -0.1)
		"angry":
			# one finger, for emphasis
			_edge_hand(b, 124)
			_up(b, [[-150, -92, 44], [-252, -44, 46], [-222, -140, 30]])
			Hands.open(b, "clement", Vector2(-216, -186), 0.1, -1, 0.02, 1)
		"greedy":
			# hands together, nearly praying
			_up(b, [[-196, -80, 44], [-168, 2, 44], [-54, -30, 28]])
			_up(b, [[200, -80, 44], [176, 4, 44], [62, -28, 28]])
			Hands.open(b, "clement", Vector2(-12, -58), 0.32, -1, 0.0)
			Hands.open(b, "clement", Vector2(24, -54), -0.28, 1, 0.0)
		"suspicious":
			# holds his coat shut
			_up(b, [[-194, -80, 44], [-184, 2, 44], [-70, -50, 28]])
			_up(b, [[196, -80, 44], [186, 6, 44], [66, -34, 28]])
			Hands.fist(b, "clement", Vector2(-28, -66), 0.3, -1)
			Hands.fist(b, "clement", Vector2(22, -38), -0.2, 1)
		"hurt":
			# holds the wig on
			_edge_hand(b, -118)
			_up(b, [[140, -66, 44], [270, -110, 48], [246, -230, 36], [196, -326, 27]])
			Hands.open(b, "clement", Vector2(164, -372), -0.8, 1, 0.12)
		"lying":
			# hand on heart
			_edge_hand(b, 132)
			_up(b, [[-192, -84, 44], [-198, 0, 46], [-84, -44, 28]])
			Hands.open(b, "clement", Vector2(-34, -64), 1.25, -1, 0.1)


static func _up(b: Block, joints: Array) -> void:
	Hands.arm(b, joints, Palette.BLUE)
	var n := joints.size()
	var to := Vector2(joints[n - 1][0], joints[n - 1][1])
	var from := Vector2(joints[n - 2][0], joints[n - 2][1])
	var keep := b.xf
	b.xf = b.xf * Transform2D((to - from).angle() + PI * 0.5, to)
	b.slab([-44, -12, 42, -16, 46, 20, -46, 24], Palette.BRICK, 7)
	b.line([-34, 6, 36, 1], 3, 5)
	b.xf = keep


static func _edge_hand(b: Block, x: float) -> void:
	# the cuff swallows him; fingers hook the edge
	b.slab([x - 52, -52, x + 50, -58, x + 58, 4, x - 56, 10], Palette.BLUE, 8)
	b.slab([x - 58, -22, x + 58, -28, x + 62, 8, x - 60, 14], Palette.BRICK, 8)
	b.line([x - 40, -6, x + 44, -12], 3, 4)
	b.blob([x - 40, 4, x, -2, x + 38, 2, x + 44, 18, x, 26, x - 44, 20], Palette.PAPER, 6)
	for i in 4:
		Hands._finger(b, "clement", Vector2(x - 30 + i * 20, 10), PI + (1.5 - i) * 0.1, [36, 47, 44, 32][i])


## A flea off the wig. step counts eighths of a second.
static func flea(b: Block, step: int) -> void:
	var hop := [[-60, -548], [-44, -580], [-22, -592], [4, -582], [18, -548]]
	var k := step % 29
	if k >= hop.size():
		return
	var p := Vector2(hop[k][0], hop[k][1])
	b.fill(PackedVector2Array([p + Vector2(-5, 1), p + Vector2(0, -4), p + Vector2(6, 0), p + Vector2(1, 4)]), Palette.PAPER)
