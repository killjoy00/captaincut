class_name Nan
## Cook, 61. Wider than she is tall. Bitten ear, white eye, one good pan.

const POSE := {
	"pleased": {"tilt": -0.06, "drop": -6, "wide": 1.0, "tall": 1.0, "lean": 0.0, "aside": 40},
	"angry": {"tilt": -0.05, "drop": -8, "wide": 0.98, "tall": 1.1, "lean": 0.1, "aside": 0},
	"greedy": {"tilt": 0.05, "drop": 26, "wide": 1.04, "tall": 0.86, "lean": 0.0, "aside": 26},
	"suspicious": {"tilt": -0.16, "drop": 10, "wide": 1.0, "tall": 0.96, "lean": -0.08, "aside": -56},
	"hurt": {"tilt": 0.12, "drop": 22, "wide": 0.95, "tall": 0.9, "lean": 0.05, "aside": 66},
	"lying": {"tilt": -0.12, "drop": 20, "wide": 1.0, "tall": 1.06, "lean": 0.0, "aside": -64},
}


static func body(b: Block, mood: String) -> void:
	var pose: Dictionary = POSE[mood]
	var keep := b.xf
	if mood != "angry":
		_pan(b)
	b.xf = b.xf * Transform2D(0, Vector2(pose.wide, pose.tall), pose.lean, Vector2.ZERO)
	var dress := [-292, 30, -306, -70, -272, -142, -190, -178, -80, -190, 90, -190, 200, -172, 278, -128, 304, -50, 298, 30]
	b.margin(dress, 11, false)
	var d := b.slab(dress, Palette.BRICK, 9)
	b.fill(b.whittle(Block.pts([304, -50, 280, -124, 244, -142, 262, -96, 258, -40, 276, 28, 298, 28]), true, 16, 2.5), Palette.INK)
	for fold in [[150, -176, 176, -120, 166, -40], [206, -164, 224, -110, 214, -60], [-170, -174, -206, -120, -198, -52], [-222, -160, -262, -104, -262, -50]]:
		b.line(fold, 9, 1)
	b.chips(d, 14, 6, Palette.INK)
	# apron, never washed
	var bib := b.slab([-122, 30, -132, -92, -96, -150, 6, -142, 104, -152, 142, -88, 130, 30], Palette.PAPER, 7)
	b.line([-98, -148, -124, -184], 12, 10)
	b.line([106, -150, 128, -184], 12, 10)
	b.fill(b.whittle(Block.curve(Block.pts([-84, -84, -50, -96, -34, -78, -44, -58, -40, -26, -50, -20, -58, -52, -80, -60])), true, 11, 3), Palette.BRICK, Block.SLIP_RED)
	b.fill(b.whittle(Block.curve(Block.pts([58, -100, 82, -106, 92, -84, 70, -74])), true, 9, 2), Palette.BRICK, Block.SLIP_RED)
	b.rake(bib, 1.5, 26, 3.5, Palette.INK, 0.4, 34)
	b.fill(b.whittle(Block.pts([142, -88, 128, -84, 116, -20, 122, 26, 134, 26])), Palette.INK)
	b.xf = keep
	if mood != "angry":
		# string the pan hangs by
		b.line([-214, -176, -150, -120, -40, -60, 60, 10], 11, 11)
		b.line([-214, -176, -150, -120, -40, -60, 60, 10], 4, 4, Palette.PAPER)
	_head(b, mood)


static func _pan(b: Block) -> void:
	# slung on her back, handle up
	var keep := b.xf
	b.xf = b.xf * Transform2D(-0.16, Vector2(-222, -236))
	_pan_at(b)
	b.xf = keep


## The pan with its middle at the origin and the handle straight up.
static func _pan_at(b: Block, egg := true) -> void:
	var bowl := [-84, -4, -76, -46, -36, -78, 22, -80, 68, -50, 84, 2, 68, 50, 24, 78, -32, 78, -70, 46]
	var handle := [-15, -70, -10, -206, 0, -222, 18, -220, 26, -204, 17, -70]
	b.margin(bowl, 10)
	b.margin(handle, 10, false)
	b.slab(handle, Palette.INK, 6)
	b.blob([2, -206, 10, -212, 16, -204, 12, -192, 4, -192], Palette.PAPER, 2)
	b.line([-2, -180, 2, -88], 5, 2, Palette.PAPER)
	b.blob(bowl, Palette.INK, 8)
	b.edge(b.whittle(Block.curve(Block.pts([-62, -2, -54, -36, -22, -58, 20, -58, 52, -34, 62, 4, 48, 38, 14, 58, -26, 56, -52, 32]))), 6, true, Palette.PAPER)
	if not egg:
		return
	# egg, burnt on
	b.fill(b.whittle(Block.curve(Block.pts([-30, 8, -12, -12, 12, -6, 26, 14, 8, 30, -16, 26])), true, 9, 2), Palette.PAPER)
	b.fill(b.whittle(Block.curve(Block.pts([-10, 6, 4, 2, 12, 12, 0, 20])), true, 7, 1), Palette.BRICK, Block.SLIP_RED * 0.6)


static func _head(b: Block, mood: String) -> void:
	var pose: Dictionary = POSE[mood]
	var keep := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(0, pose.drop)) \
			* Transform2D(0, Vector2(0, -150)) * Transform2D(pose.tilt, Vector2.ZERO) * Transform2D(0, Vector2(0, 150))
	var skull := [-96, -372, -30, -400, 50, -398, 108, -362, 122, -300, 138, -252, 176, -208, 184, -158, 150, -112, 70, -94, -20, -92, -110, -100, -168, -132, -184, -186, -158, -238, -128, -290, -118, -336]
	var rag := [-132, -318, -128, -372, -92, -414, -26, -438, 48, -434, 104, -406, 130, -360, 130, -316, 92, -352, 34, -366, -40, -360, -96, -340]
	var aside: float = pose.aside
	if mood != "angry":
		b.face_aside(aside, 190)
		b.margin(skull, 11)
	b.margin(rag, 11)
	b.margin([-70, -430, -128, -446, -176, -420, -196, -376, -174, -372, -136, -404, -84, -404], 9)
	b.margin([-66, -424, -70, -466, -44, -482, -34, -450, -40, -424], 9)
	b.face_front()
	if mood == "angry":
		_side(b)
		_rag(b, rag)
		b.xf = keep
		return
	if aside <= 0.0:
		_good_ear(b, aside * 0.4)
	if aside >= 0.0:
		_bitten_ear(b, aside * 0.4)
	b.face_aside(aside, 190)
	b.blob(skull, Palette.PAPER, 10)
	b.face_front()
	if aside > 0.0:
		_good_ear(b, aside * 0.5)
	elif aside < 0.0:
		_bitten_ear(b, aside * 0.5)
	b.face_aside(aside, 190)
	# cheeks painted a bit off
	b.rake(Block.curve(Block.pts([-156, -224, -112, -240, -82, -214, -92, -178, -132, -166, -160, -190])), 0.5, 8, 5.5, Palette.BRICK, 0.95, 26)
	b.rake(Block.curve(Block.pts([80, -222, 116, -234, 146, -204, 138, -172, 104, -166, 78, -192])), 2.6, 8, 5.5, Palette.BRICK, 0.95, 26)
	b.follow([126, -300, 138, -252, 176, -208, 184, -158, 150, -112, 70, -94, -20, -92, -110, -100, -168, -132], -1.0, 4, 10, 8)
	b.follow([-168, -132, -184, -186, -160, -236], -1.0, 2, 10, 6)
	# second and third chins
	b.line([-104, -118, -40, -104, 40, -106, 98, -124], 4, 7)
	b.line([-66, -132, -10, -124, 48, -130], 2, 4)
	_eyes(b, mood)
	_mouth(b, mood)
	b.face_front()
	var flat := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(aside * 1.3, 0))
	_nose(b)
	b.xf = flat
	b.face_aside(aside, 190)
	_rag(b, rag)
	b.face_front()
	b.xf = keep


static func _good_ear(b: Block, by: float) -> void:
	var keep := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(by, 0))
	b.blob([-122, -292, -156, -304, -170, -276, -160, -240, -134, -228, -118, -256], Palette.PAPER, 7)
	b.line([-136, -290, -156, -272, -142, -248], 5, 2)
	b.xf = keep


## The one the goose had.
static func _bitten_ear(b: Block, by: float) -> void:
	var keep := b.xf
	b.xf = b.xf * Transform2D(0, Vector2(by, 0))
	var bitten := [112, -298, 144, -322, 166, -316, 158, -296, 178, -290, 172, -274, 194, -280, 212, -256, 204, -222, 170, -200, 132, -212]
	if by >= 0.0:
		b.margin(bitten, 9, false)
	b.slab(bitten, Palette.PAPER, 9)
	b.line([146, -262, 180, -254, 186, -234, 160, -220], 5, 3)
	b.line([150, -276, 162, -250, 156, -238], 4, 2)
	b.xf = keep


## Side on, shouting to the right. The white eye is the one you get.
static func _side(b: Block) -> void:
	var skull := [-96, -372, -30, -400, 50, -398, 102, -362, 112, -326, 124, -308, 108, -288, 142, -288, 186, -268, 202, -234, 184, -206, 136, -200, 146, -184, 138, -160, 142, -130, 126, -106, 60, -88, -30, -88, -120, -98, -176, -134, -192, -190, -164, -240, -138, -290, -128, -336]
	b.margin(skull, 11)
	b.blob(skull, Palette.PAPER, 10)
	b.rake(Block.curve(Block.pts([-34, -216, 10, -232, 44, -206, 30, -168, -8, -160, -40, -184])), 0.5, 8, 5.5, Palette.BRICK, 0.95, 26)
	b.follow([126, -106, 60, -88, -30, -88, -120, -98, -176, -134, -190, -190], 1.0, 3, 10, 8)
	b.line([-84, -150, -40, -118, 30, -112, 84, -120], 2, 8)
	b.line([-120, -176, -92, -134], 1, 7)
	# all the way open
	Face.gob(b, [46, -160, 78, -186, 124, -192, 158, -190, 152, -160, 154, -122, 110, -120, 66, -132],
		[[92, 18, 16, true], [130, 18, 20, true], [112, 16, 13, false]], 7)
	b.line([34, -196, 22, -164, 36, -132], 2, 8)
	# spit
	for p in [[186, -168], [206, -150], [198, -184]]:
		b.fill(b.whittle(Block.pts([p[0] - 6, p[1], p[0], p[1] - 4, p[0] + 9, p[1], p[0], p[1] + 5]), true, 5, 1), Palette.PAPER)
	b.wedges([196, -224, 176, -206, 140, -202], [176, -236, 160, -226, 136, -222], 8, 8)
	b.line([134, -204, 124, -216, 134, -230, 150, -226], 9, 4)
	b.line([108, -288, 98, -266, 112, -244], 7, 2)
	for pore in [[158, -258], [174, -244], [150, -240]]:
		b.line([pore[0], pore[1], pore[0] + 5, pore[1] + 3], 4, 2)
	_white(b, Vector2(62, -284), 42, 22, 0.75, 0.6, 0.28)
	Face.brow(b, [14, -322, 54, -316, 92, -300], 9, 17, 7, 10)
	b.line([34, -262, 58, -252, 84, -258], 2, 5)
	b.blob([-82, -296, -46, -306, -28, -274, -40, -236, -68, -224, -84, -254], Palette.PAPER, 8)
	b.line([-66, -286, -46, -272, -56, -244], 6, 2)
	b.blob([-14, -122, -6, -130, 4, -124, 0, -114, -12, -114], Palette.PAPER, 5)
	b.line([-8, -116, -16, -100], 3, 1.5)


static func _rag(b: Block, rag: Array) -> void:
	# head rag with two ears of its own
	b.blob(rag, Palette.BLUE, 9)
	b.wedges([130, -330, 122, -372, 96, -410, 44, -434], [96, -350, 92, -376, 72, -396, 32, -412], 15, 8)
	for stripe in [[-118, -330, -104, -374, -72, -404], [-86, -344, -70, -384, -42, -416], [-48, -356, -34, -396, -14, -424], [-6, -362, 2, -400, 14, -422], [38, -362, 42, -396, 46, -422]]:
		b.line(stripe, 9, 5, Palette.PAPER)
	b.blob([-76, -426, -128, -446, -176, -420, -198, -374, -186, -366, -172, -372, -146, -402, -84, -404], Palette.BLUE, 8)
	b.blob([-66, -422, -74, -462, -56, -482, -40, -478, -34, -448, -42, -420], Palette.BLUE, 8)
	b.line([-88, -420, -132, -426, -168, -396], 6, 2)
	b.line([-56, -434, -56, -464], 5, 2)
	b.blob([-88, -424, -64, -438, -42, -426, -42, -402, -66, -392, -88, -404], Palette.BLUE, 8)
	# hair getting out
	b.line([-120, -326, -134, -304, -126, -286], 5, 2)
	b.line([-112, -330, -118, -310, -108, -296], 4, 2)
	b.line([112, -330, 124, -308, 116, -290], 4, 2)


static func _nose(b: Block) -> void:
	# a potato
	var n := Block.pts([-26, -290, -14, -304, 14, -302, 24, -276, 48, -254, 58, -222, 42, -194, 8, -184, -34, -188, -60, -210, -56, -242, -34, -262])
	b.fill(Block.curve(n, true, 3), Palette.PAPER)
	b.wedges([-50, -204, -20, -192, 20, -190, 46, -204], [-36, -220, -14, -214, 16, -212, 34, -222], 13, 6)
	for pore in [[-18, -236], [4, -244], [22, -232], [-30, -222], [8, -226]]:
		b.line([pore[0], pore[1], pore[0] + 5, pore[1] + 3], 4, 2)
	b.line([-28, -288, -36, -262, -60, -242, -66, -212, -40, -188, -18, -186], 3, 8)
	b.line([18, -298, 26, -274, 52, -254, 62, -220, 44, -192, 22, -184], 4, 9)
	b.line([-20, -190, -30, -200, -40, -192], 7, 4)
	b.line([10, -184, 22, -198, 34, -192], 7, 4)
	b.line([-20, -190, 0, -180, 14, -184], 6, 7)
	b.wedges([54, -250, 62, -220, 46, -194], [34, -242, 40, -220, 30, -204], 7, 6)
	# two hairs on the chin
	b.blob([-92, -128, -84, -136, -74, -130, -78, -120, -90, -120], Palette.PAPER, 5)
	b.line([-86, -122, -94, -106], 3, 1.5)
	b.line([-80, -121, -80, -104], 3, 1.5)


static func _eyes(b: Block, mood: String) -> void:
	# her right eye, on the left here, has been white since the lye
	var l := Vector2(-76, -276)
	var r := Vector2(74, -282)
	var bag := func(x: float, y: float) -> void:
		b.line([x - 26, y, x, y + 9, x + 26, y - 1], 3, 5)
		b.line([x - 18, y + 9, x + 2, y + 16, x + 20, y + 8], 2, 4)
	match mood:
		"pleased":
			_white(b, l, 48, 20, 0.45, 0.2, 0.0)
			Face.eye(b, r, 50, 22, 0.55, 0.15, Vector2(-3, -4), 0.05, 8)
			Face.brow(b, [-116, -308, -78, -326, -40, -316], 8, 12, 6, 9)
			Face.brow(b, [38, -322, 76, -334, 108, -310], 12, 7, 6, 9)
			bag.call(-76, -262)
			bag.call(74, -268)
		"angry":
			_white(b, l, 48, 20, 0.6, 0.6, 0.22)
			Face.eye(b, r, 54, 24, 0.7, 0.6, Vector2(-8, 1), -0.22, 7)
			Face.brow(b, [-120, -322, -76, -308, -36, -284], 10, 18, 7, 10)
			Face.brow(b, [30, -286, 74, -314, 114, -326], 18, 9, 7, 10)
			bag.call(-76, -256)
			b.line([-10, -318, -6, -340], 5, 2)
			b.line([8, -316, 12, -334], 4, 2)
		"greedy":
			_white(b, l, 50, 24, 0.9, 0.5, 0.0)
			Face.eye(b, r, 60, 32, 1.0, 0.7, Vector2(-6, 10), 0.0, 10)
			Face.brow(b, [-116, -314, -78, -330, -38, -320], 8, 12, 6, 9)
			Face.brow(b, [34, -326, 74, -346, 112, -324], 12, 7, 6, 9)
			bag.call(74, -254)
		"suspicious":
			_white(b, l, 46, 18, 0.2, 0.15, 0.05)
			Face.eye(b, r, 60, 32, 1.0, 0.55, Vector2(-15, 0), 0.0, 9)
			Face.brow(b, [-118, -296, -78, -298, -38, -288], 12, 17, 7, 10)
			Face.brow(b, [32, -324, 72, -348, 114, -330], 12, 8, 6, 9)
			bag.call(-76, -268)
			b.line([44, -262, 74, -254, 104, -262], 3, 5)
		"hurt":
			# looks at the wall, not at you
			_white(b, l, 46, 20, 0.35, 0.3, -0.1)
			Face.eye(b, r, 52, 24, 0.5, 0.4, Vector2(19, -3), 0.12, 8)
			Face.brow(b, [-116, -306, -78, -318, -38, -322], 8, 13, 6, 9)
			Face.brow(b, [34, -326, 72, -322, 112, -300], 13, 8, 6, 9)
			bag.call(-76, -262)
			bag.call(74, -264)
			b.line([50, -246, 76, -240, 100, -248], 2, 4)
		"lying":
			# very interested in her own hands
			_white(b, l, 48, 20, 0.15, 0.5, 0.05)
			Face.eye(b, r, 52, 24, 0.12, 0.75, Vector2(-8, 11), 0.0, 8)
			Face.brow(b, [-116, -312, -78, -334, -40, -330], 8, 12, 6, 9)
			Face.brow(b, [36, -334, 76, -344, 112, -318], 12, 7, 6, 9)
			bag.call(74, -258)


static func _white(b: Block, c: Vector2, w: float, h: float, up: float, down: float, slant: float) -> void:
	Face.eye(b, c, w, h, up, down, Vector2.ZERO, slant, 0)
	b.line([c.x - 8, c.y - h * up * 0.4, c.x + 2, c.y + 1, c.x + 9, c.y - 1], 2, 2)
	# lye scar runs down from it
	b.line([c.x - 14, c.y + 16, c.x - 20, c.y + 34, c.x - 12, c.y + 48], 4, 1.5)
	b.line([c.x - 4, c.y + 18, c.x - 6, c.y + 30], 3, 1)


static func _mouth(b: Block, mood: String) -> void:
	match mood:
		"pleased":
			Face.gob(b, [-86, -186, -40, -168, 10, -164, 60, -170, 100, -192, 82, -152, 30, -136, -30, -138, -70, -156],
				[[-44, 18, 14, true], [22, 20, 17, true], [48, 15, 11, false]], 7)
			b.line([-94, -200, -84, -176], 6, 3)
			b.line([106, -206, 98, -180], 6, 3)
		"angry":
			Face.gob(b, [-70, -140, -58, -166, -10, -176, 46, -172, 78, -150, 82, -132, 30, -140, -30, -136],
				[[-30, 18, 15, true], [30, 20, 18, true], [4, 17, 10, false]], 7)
			b.line([-82, -186, -92, -160, -84, -134], 4, 6)
			b.line([84, -188, 98, -160, 94, -130], 4, 6)
		"greedy":
			Face.gob(b, [-60, -162, -10, -172, 44, -168, 72, -178, 58, -146, 14, -136, -34, -142],
				[[-26, 18, 13, true], [32, 20, 17, true]], 7)
			b.fill(b.whittle(Block.curve(Block.pts([44, -150, 64, -172, 86, -182, 94, -164, 74, -146])), true, 9, 1), Palette.BRICK, Block.SLIP_RED)
			b.line([46, -150, 68, -174, 88, -184, 96, -164, 74, -144, 50, -142], 4, 6)
		"suspicious":
			b.line([-54, -152, -20, -164, 24, -160, 62, -166], 5, 9)
			b.line([64, -178, 72, -164, 66, -150], 3, 5)
			b.line([-18, -144, 8, -140, 34, -146], 2, 5)
			for x in [-34, -14, 8, 30]:
				b.line([x, -170, x + 2, -156], 3, 3)
		"hurt":
			# lips folded in where teeth used to be
			b.line([-46, -148, -20, -156, 12, -154, 40, -157, 58, -146], 6, 8)
			for x in [-32, -16, 0, 18, 34, 48]:
				b.line([x, -170 + absf(x) * 0.06, x + 1, -161 + absf(x) * 0.06], 2, 3)
			b.line([-64, -166, -72, -144, -62, -128], 3, 5)
			b.line([76, -166, 84, -144, 74, -128], 3, 5)
		"lying":
			# hums
			b.blob([-14, -156, 6, -166, 26, -156, 24, -138, 6, -130, -12, -138], Palette.INK, 6)
			b.line([-34, -168, -42, -148, -30, -128], 3, 5)
			b.line([46, -168, 54, -148, 42, -128], 3, 5)


static func hands(b: Block, mood: String) -> void:
	match mood:
		"pleased": _folded(b)
		"angry":
			# the pan comes off her back
			_ham(b, [[-290, -70, 50], [-250, 4, 46], [-124, 12, 32]])
			Hands.fist(b, "nan", Vector2(-84, 10), 0.0, -1)
			_ham(b, [[236, -120, 54], [322, -70, 52], [302, -180, 36]])
			var keep := b.xf
			b.xf = b.xf * Transform2D(0.35 + PI, Vector2(348, -398))
			_pan_at(b, false)
			b.xf = keep
			Hands.fist(b, "nan", Vector2(292, -222), 0.3, 1)
		"greedy":
			# hand out, well?
			_ham(b, [[-296, -80, 50], [-270, 6, 46], [-190, 26, 32]])
			Hands.fist(b, "nan", Vector2(-150, 22), 0.0, -1)
			_ham(b, [[296, -90, 50], [282, 16, 46], [168, 50, 32]])
			Hands.beg(b, Vector2(100, 56), 0.06)
		"suspicious":
			# chin on her fist
			_ham(b, [[-294, -70, 50], [-232, 10, 46], [-66, 20, 32]])
			Hands.flat(b, "nan", Vector2(-24, 24), -1.25, 1)
			_ham(b, [[280, -96, 48], [262, 6, 48], [180, -76, 36]])
			Hands.fist(b, "nan", Vector2(150, -116), -0.45, 1)
		"hurt":
			# wrings the apron
			_ham(b, [[-290, -76, 50], [-242, -4, 46], [-90, -6, 32]])
			_ham(b, [[290, -76, 50], [242, -4, 46], [94, -4, 32]])
			b.slab([-60, 6, -30, -40, 28, -44, 62, 2, 40, 38, 10, 24, -14, 44, -44, 34], Palette.PAPER, 7)
			b.line([-30, 26, -14, -14, -20, -34], 3, 6)
			b.line([24, 22, 12, -8, 18, -36], 3, 6)
			b.line([0, 20, -2, -30], 5, 3)
			Hands.fist(b, "nan", Vector2(-52, -12), 0.2, -1)
			Hands.fist(b, "nan", Vector2(56, -10), -0.15, 1)
		"lying":
			# picks at a thumbnail
			_ham(b, [[-294, -70, 50], [-244, 2, 46], [-100, 0, 32]])
			_ham(b, [[294, -70, 50], [240, 4, 46], [84, 2, 32]])
			Hands.open(b, "nan", Vector2(-48, 0), 1.35, -1, 0.05)
			Hands.fist(b, "nan", Vector2(46, -8), 0.1, 1)


static func _ham(b: Block, joints: Array) -> void:
	# bare from the elbow; the sleeve stops where she rolled it
	Hands.arm(b, joints, Palette.PAPER)
	var a := Vector2(joints[0][0], joints[0][1])
	var c := Vector2(joints[1][0], joints[1][1])
	var keep := b.xf
	b.xf = b.xf * Transform2D((c - a).angle() - PI * 0.5, a.lerp(c, 0.35))
	b.slab([-58, -34, 56, -38, 62, 22, -56, 28], Palette.BRICK, 9)
	b.line([-50, 6, 54, 0], 5, 7)
	b.xf = keep


static func _folded(b: Block) -> void:
	# forearms folded on the table like two hams
	b.blob([286, -66, 298, -20, 270, 22, 180, 34, 60, 30, -40, 26, -58, 2, -30, -18, 80, -24, 180, -40, 236, -72], Palette.PAPER, 9)
	b.follow([60, 30, 180, 34, 270, 22, 296, -20], 1.0, 3, 9, 7)
	b.blob([-288, -70, -304, -20, -276, 26, -190, 42, -60, 38, 40, 34, 62, 14, 40, -8, -60, -16, -170, -30, -240, -72], Palette.PAPER, 9)
	b.follow([-304, -20, -276, 26, -190, 42, -60, 38], 1.0, 3, 9, 7)
	b.line([-246, -58, -226, -34, -196, -24], 3, 5)
	# fingers over the far elbow
	for f in [[30, -26, 74, -30, 88, -16, 76, -8, 34, -6], [34, -10, 82, -12, 96, 0, 84, 8, 38, 10], [34, 6, 80, 6, 92, 17, 80, 24, 36, 26], [26, 20, 66, 23, 76, 33, 62, 39, 28, 38]]:
		b.blob(f, Palette.PAPER, 6)
	# rolled sleeves
	b.slab([-308, -84, -236, -92, -222, -50, -300, -34], Palette.BRICK, 8)
	b.slab([240, -90, 306, -76, 304, -28, 228, -48], Palette.BRICK, 8)
	b.line([-298, -58, -232, -72], 4, 5)
	b.line([238, -68, 300, -52], 4, 5)
	# burn from the oven door
	b.line([-150, -8, -118, 2], 5, 2)
	b.line([-144, 4, -120, 12], 4, 2)
