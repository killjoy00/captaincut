class_name Clement
## Lookout, 19. A long nose in a judge's wig. The wig is the biggest thing about
## him, so he hides in it, preens it and loses it.

const HEAD := {
	"pleased": [0, 0, 0.05], "angry": [14, 4, 0.3], "greedy": [-84, 36, -0.16],
	"suspicious": [0, 16, 0.0], "hurt": [0, 196, 0.0], "lying": [6, -4, -0.03],
}


static func _tip(mood: String) -> Transform2D:
	var h: Array = HEAD[mood]
	return Transform2D(h[2], Vector2(h[0], h[1] - 250)) * Transform2D(0, Vector2(0, 250))


static func body(b: Block, mood: String) -> void:
	var keep := b.xf
	var h: Array = HEAD[mood]
	# he sinks under the table when it hurts
	b.xf = keep * Transform2D(0, Vector2(0, h[1] if mood == "hurt" else 0))
	var low: float = 24.0 - (h[1] if mood == "hurt" else 0)
	b.slab([-114, low, -126, minf(-186, low - 20), -84, -272, 78, -280, 124, minf(-198, low - 26), 114, low], Palette.PAPER, 10)
	b.line([-2, -240, 2, low - 4], 6, 6)
	for y: float in [-196, -146, -96, -44]:
		if y > low - 20:
			continue
		Face.dot(b, Vector2(22, y), 9, Palette.BRICK)
	# button he bought, sewn on where it doesn't go
	if low > 0.0:
		Face.dot(b, Vector2(-58, -168), 9, Palette.BLUE)
	b.xf = keep
	if mood == "greedy":
		b.slab([-30, -246, -98, -300, -62, -334, 34, -262], Palette.PAPER, 8)
	b.xf = keep * _tip(mood)
	_wig(b, mood)
	b.xf = keep if mood != "hurt" else keep * Transform2D(0, Vector2(0, h[1]))
	b.slab([-36, -270, 32, -274, 46, -232, 4, -206, -42, -228], Palette.BRICK, 8)
	b.line([0, -252, 6, -226], 5, 4)
	b.xf = keep


static func _wig(b: Block, mood: String) -> void:
	var keep := b.xf
	var slid := Transform2D(0.16, Vector2(-64, -18)) if mood == "hurt" else Transform2D.IDENTITY
	b.xf = keep * slid
	b.blob([-126, -234, -152, -300, -136, -360, -154, -422, -114, -500, -54, -550, 0, -516, 54, -544, 110, -498, 148, -418, 132, -358, 150, -298, 126, -240, 74, -250, 0, -262, -76, -246], Palette.PAPER, 10)
	for s: int in [-1, 1]:
		for y: float in [-418, -354, -290]:
			b.line([s * 140, y, s * 106, y + 17, s * 74, y + 2], 9, 5)
	if mood == "suspicious":
		_curtains(b)
		b.xf = keep
		return
	Face.patch(b, [-60, -254, -64, -452, -30, -484, 30, -484, 62, -452, 60, -254], Palette.INK)
	b.xf = keep
	b.slab([-40, -280, -46, -446, 44, -450, 42, -282, 2, -260], Palette.PAPER, 7)
	_face(b, mood)
	if mood == "hurt":
		# the front of it comes down over one eye
		b.xf = keep * slid
		b.blob([-66, -440, -50, -492, 20, -508, 70, -480, 66, -440, 16, -424, -30, -428], Palette.PAPER, 8)
		b.xf = keep


static func _nose(b: Block, tip: Vector2, thick := 1.0) -> void:
	b.slab([4, -418, tip.x + 8, tip.y - 7, tip.x, tip.y + 2, tip.x + 10, tip.y + 8, 8, -418 + 62 * thick], Palette.PAPER, 8)
	# it always runs
	Face.drip(b, tip + Vector2(4, 4))


static func _face(b: Block, mood: String) -> void:
	var l := Vector2(-22, -420)
	var r := Vector2(24, -422)
	match mood:
		"pleased":
			Face.lid(b, l, 20, -7)
			Face.lid(b, r, 20, -7)
			_nose(b, Vector2(-134, -366))
			b.line([-20, -318, 4, -306, 32, -326], 8, 8)
		"angry":
			Face.lid(b, l, 22, 5)
			Face.lid(b, r, 22, 5)
			b.line([-40, -444, -12, -436], 7, 8)
			b.line([12, -436, 40, -446], 8, 7)
			_nose(b, Vector2(-134, -366))
			b.line([-8, -306, 12, -316, 32, -304], 8, 8)
		"greedy":
			Face.ball(b, l + Vector2(-6, -2), 16, Vector2(-7, 7), 8)
			Face.ball(b, r + Vector2(4, -2), 16, Vector2(-7, 7), 8)
			_nose(b, Vector2(-140, -350))
			b.blob([-4, -322, 14, -330, 26, -318, 12, -304], Palette.INK, 4)
		"hurt":
			Face.ball(b, r + Vector2(4, 8), 17, Vector2(-2, 5), 7)
			Face.drip(b, Vector2(32, -394), 0.9)
			_nose(b, Vector2(-128, -344))
			b.line([-12, -308, 10, -322, 32, -306], 8, 8)
		"lying":
			Face.ball(b, l + Vector2(-6, -4), 17, Vector2(-8, -4), 6)
			Face.ball(b, r + Vector2(6, -4), 17, Vector2(8, 3), 6)
			_nose(b, Vector2(-134, -366))
			Face.gob(b, [-34, -336, 44, -342, 38, -300, -28, -296], [[-26, -331, 13, 13], [-9, -332, 13, 13], [8, -333, 13, 13], [25, -334, 11, 13], [-22, -314, 13, 12], [-5, -314, 13, 12], [12, -315, 13, 12]], false)
			for d: Array in [[78, -486], [100, -450]]:
				Face.drip(b, Vector2(d[0], d[1]))


## Both halves pulled shut round one eye.
static func _curtains(b: Block) -> void:
	Face.patch(b, [4, -500, 34, -482, 42, -446, 24, -396, 12, -262, -8, -262, -6, -396, -26, -446], Palette.INK, true)
	Face.ball(b, Vector2(8, -450), 19, Vector2(-9, 2), 8)
	_nose(b, Vector2(-124, -352), 0.8)


static func hands(b: Block, mood: String) -> void:
	match mood:
		"pleased":
			_arm(b, [-104, -196, -170, -96, -106, -30])
			Hands.fist(b, Vector2(-92, -6), 0.0, 0.85)
			# one curl, round one finger
			_arm(b, [100, -204, 216, -170, 180, -266])
			Hands.point(b, Vector2(166, -296), -2.6, 0.95, 1)
		"angry":
			_arm(b, [-104, -196, -170, -120, 40, -92])
			_arm(b, [102, -200, 172, -110, 40, -112, -46, -138])
			Hands.fist(b, Vector2(-70, -148), 0.3, 0.9, -1)
		"greedy":
			_arm(b, [104, -196, 158, -100, 78, -36])
			Hands.fist(b, Vector2(58, -12), 0.0, 0.85, -1)
			_arm(b, [-100, -190, -176, -110, -166, -26])
			Hands.spider(b, Vector2(-168, 0), 0.15, 0.95)
		"suspicious":
			_arm(b, [-104, -186, -196, -170, -78, -276])
			_arm(b, [104, -190, 200, -170, 86, -284])
			Hands.fist(b, Vector2(-50, -300), 0.7, 0.95)
			Hands.fist(b, Vector2(56, -308), -0.7, 0.95, -1)
		"hurt":
			Hands.spider(b, Vector2(-160, -6), 0.05, 0.95)
			Hands.spider(b, Vector2(160, -8), -0.05, 0.95)
		"lying":
			_arm(b, [102, -200, 176, -96, 122, -26])
			Hands.spider(b, Vector2(112, -4), 0.0, 0.9)
			_arm(b, [-104, -196, -176, -110, -62, -146])
			Hands.flat(b, Vector2(-28, -156), 1.2, 1.0, -1)


## Coat sleeve with somebody else's red cuff on it.
static func _arm(b: Block, joints: Array) -> void:
	Hands.arm(b, joints, 46, Palette.PAPER)
	var p := Block.curve(Block.pts(joints), false, 6)
	var n := p.size()
	Hands.arm(b, [p[n - 4].x, p[n - 4].y, p[n - 1].x, p[n - 1].y], 58, Palette.BRICK)


## One flea, in a hurry, every few seconds.
static func flea(b: Block, step: int, mood: String) -> void:
	b.xf = b.xf * _tip(mood)
	var hop := [[-60, -526], [-46, -560], [-22, -566], [2, -552], [16, -514]]
	var k := step % 29
	if k < hop.size():
		Face.dot(b, Vector2(hop[k][0], hop[k][1]), 5)
