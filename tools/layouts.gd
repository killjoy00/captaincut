extends SceneTree
const I := Palette.INK
const P := Palette.PAPER
const R := Palette.BRICK
const B := Palette.BLUE

class Sheet extends Node2D:
	var draws: Array = []
	func _draw() -> void:
		for d in draws:
			var b: Block = d[0]
			if d[1] != null: b.colors.fill(d[1])
			b.stamp(self)

var sheet: Sheet

func _init() -> void: _go.call_deferred()

func add(b: Block, tint = null) -> Block:
	sheet.draws.append([b, tint])
	return b

func at(x: float, y: float, k := 1.0, turn := 0.0) -> Block:
	var b := Block.new(int(x * 3 + y))
	b.xf = Transform2D(turn, Vector2(k, k), 0, Vector2(x, y))
	return add(b)

func flat(b: Block, p: Array, c: Color, round := false) -> void:
	Face.patch(b, p, c, round)

func dot(b: Block, x: float, y: float, r: float, c := Palette.INK) -> void:
	if r < 14.0:
		Face.dot(b, Vector2(x, y), r, c)
		return
	var p := PackedVector2Array()
	for i in 22: p.append(Vector2(x, y) + Vector2.from_angle(i * TAU / 22.0) * r)
	b.fill(b.whittle(p, true, 18, 1.2), c)

func star(who: String, mood: String, x: float, y: float, k: float, tint = null, arms := true) -> void:
	var xf := Transform2D(0, Vector2(k, k), 0, Vector2(x, y))
	add(Stars.body(who, mood, xf), tint)
	if arms: add(Stars.hands(who, mood, xf), tint)

func eyes(x: float, y: float, gap: float, look: Vector2, r := 15.0) -> void:
	var b := at(x, y)
	for s in [-1, 1]:
		dot(b, s * gap, 0, r, P)
		dot(b, s * gap + look.x, look.y, r * 0.45, I)

func say(text: String, x: float, y: float, size: float, col: Color) -> void:
	Letters.put(at(0, 0), text, Vector2(x, y), size, col)

## One plain sign for each thing. f is the shape, g what it is cut out of.
func icon(what: String, x: float, y: float, k: float, f: Color, g: Color) -> void:
	var b := at(x, y, k)
	match what:
		"ruby":
			flat(b, [-58, -70, -30, -104, 32, -106, 60, -70, 2, 0], R)
			b.line([-58, -70, 60, -70], 6, 6, g); b.line([-30, -102, -16, -70, 2, -6], 6, 5, g); b.line([32, -104, 18, -70, 4, -6], 6, 5, g)
		"coins":
			for c in [[-34, 0], [-30, -24], [-36, -48], [32, 0], [36, -24]]:
				flat(b, [c[0] - 36, c[1] - 18, c[0] + 36, c[1] - 19, c[0] + 37, c[1], c[0] - 35, c[1] + 1], f)
			dot(b, 34, -76, 30, f); dot(b, 34, -76, 19, g); dot(b, 34, -76, 12, f)
		"rum":
			dot(b, 0, -48, 50, f); flat(b, [-17, -88, -14, -132, 16, -132, 18, -88], f)
			b.line([14, -120, 54, -112, 40, -76], 13, 13, f); flat(b, [-12, -146, 13, -147, 12, -132, -11, -131], R)
			flat(b, [-46, -64, 46, -66, 49, -36, -48, -34], R)
		"silk":
			flat(b, [-66, -104, 60, -108, 62, -66, -64, -62], R); dot(b, 62, -87, 21, f); dot(b, 62, -87, 9, g)
			flat(b, [-62, -66, 6, -68, 12, -30, -2, 0, -20, -10, -40, 2, -66, -6], R)
			b.line([-40, -58, -44, -8], 5, 4, g); b.line([-16, -58, -18, -14], 5, 4, g)
		"powder":
			flat(b, [-42, 0, -56, -54, -42, -110, 42, -111, 56, -54, 42, 0], f)
			b.line([-50, -82, 50, -83], 9, 9, g); b.line([-50, -28, 50, -28], 9, 9, g)
			b.line([4, -110, 14, -132, 38, -134], 7, 6, f); flat(b, [36, -150, 46, -138, 60, -140, 48, -128, 52, -114, 38, -124, 28, -118, 32, -132], R)
		"medicine":
			flat(b, [-60, 0, -62, -82, 60, -84, 61, 0], f); b.line([-24, -84, -20, -112, 20, -113, 24, -84], 11, 11, f)
			flat(b, [-16, -10, -17, -46, -7, -54, -7, -70, 8, -70, 8, -54, 17, -46, 16, -10], g); flat(b, [-13, -13, -13, -34, 13, -35, 13, -13], R)
		"timber":
			for c in [[-34, -31], [34, -31], [0, -90]]:
				dot(b, c[0], c[1], 32, f); dot(b, c[0], c[1], 22, g); dot(b, c[0] + 2, c[1], 13, f); dot(b, c[0] + 2, c[1], 6, g)
		"map":
			flat(b, [-64, -4, -60, -100, -20, -90, 22, -106, 64, -94, 60, 2, 20, -8, -22, 6], f)
			for d in [[-44, -28, -34, -38], [-24, -46, -12, -48], [0, -46, 8, -54]]: b.line(d, 8, 7, g)
			b.line([20, -76, 46, -48], 12, 12, R); b.line([46, -78, 20, -46], 12, 12, R)
		"clock":
			flat(b, [-46, 0, -46, -92, -60, -94, 0, -142, 60, -96, 46, -92, 47, 0], f)
			dot(b, 0, -56, 35, g); b.line([0, -56, -2, -84], 8, 6, f); b.line([0, -56, 18, -46], 8, 7, f); dot(b, 0, -112, 7, R)
		"gun":
			flat(b, [-72, -92, 34, -78, 56, -58, 50, -34, 26, -28, -76, -46], f); dot(b, -74, -69, 23, f); dot(b, -78, -69, 12, g); dot(b, 62, -52, 10, f)
			dot(b, 6, -24, 27, f); dot(b, 6, -24, 16, g); dot(b, 6, -24, 8, R)

const LOOT := ["ruby", "rum", "map", "clock", "silk", "gun", "coins", "powder", "medicine", "timber"]

# ------------------------------------------------------------------ 1
func lamp() -> void:
	flat(at(0, 0), [0, 0, 1920, 0, 1920, 1080, 0, 1080], I)
	flat(at(1, 0), [884, 150, 1064, 150, 1480, 700, 440, 700], P)
	star("ebbe", "suspicious", 250, 740, 1.3, B, false)
	star("clement", "greedy", 1740, 740, 1.24, B, false)
	eyes(214, 172, 44, Vector2(8, 4), 19)
	eyes(1632, 258, 32, Vector2(-9, 7), 21)
	star("nan", "greedy", 960, 716, 1.12, null, false)
	var b := at(2, 0)
	b.line([960, 0, 962, 60], 9, 9, P)
	flat(b, [918, 58, 1004, 56, 1090, 152, 860, 154], R)
	flat(b, [0, 742, 440, 690, 1480, 690, 1920, 742, 1920, 1080, 0, 1080], P)
	b.line([0, 742, 440, 692, 1480, 692, 1920, 742], 9, 9, I)
	add(Stars.hands("nan", "greedy", Transform2D(0, Vector2(1.12, 1.12), 0, Vector2(960, 700))))
	for i in 10: icon(LOOT[i], 118 + i * 187, 946 + [0, 14, -4, 8, 0, 10, 4, -6, 10, 0][i], 0.98 if i in [4, 5] else 1.12, I, P)
	flat(at(3, 0), [0, 1002, 1920, 996, 1920, 1080, 0, 1080], I)
	say("13 coins by Thursday", 716, 1056, 26, P)
	say("Rum goes in", 1112, 96, 38, P); say("my crate.", 1112, 164, 38, P)

# ------------------------------------------------------------------ 2
func close() -> void:
	flat(at(0, 1), [0, 0, 1920, 0, 1920, 1080, 0, 1080], R)
	star("nan", "suspicious", 1290, 800, 0.72, I, false)
	star("clement", "suspicious", 1680, 800, 0.76, I, false)
	eyes(1278, 560, 28, Vector2(-7, 0), 14); eyes(1686, 470, 0, Vector2(-7, 0), 17)
	star("ebbe", "suspicious", 560, 1700, 3.05, null, false)
	flat(at(4, 0), [0, 792, 1920, 786, 1920, 1080, 0, 1080], I)
	for i in 10: icon(LOOT[i], 118 + i * 187, 1010 + [0, 10, -4, 8, 0, 8, 4, -6, 8, 0][i], 0.98 if i in [4, 5] else 1.12, P, I)
	say("Who moved", 1010, 150, 58, P); say("gun three?", 1010, 252, 58, P)

# ------------------------------------------------------------------ 3
func hold() -> void:
	flat(at(0, 2), [0, 0, 1920, 0, 1920, 1080, 0, 1080], B)
	var b := at(5, 0)
	# moon, sails, sea
	dot(b, 1640, 170, 92, P)
	flat(b, [944, 0, 976, 0, 978, 330, 942, 330], I)
	flat(b, [560, 0, 1360, 0, 1320, 150, 1190, 190, 960, 204, 730, 190, 600, 150], R)
	flat(b, [0, 900, 180, 880, 380, 906, 1540, 906, 1740, 884, 1920, 904, 1920, 1080, 0, 1080], I)
	# hull, cut open
	flat(b, [60, 268, 330, 330, 1590, 330, 1880, 250, 1790, 700, 1610, 960, 330, 960, 160, 720], I)
	flat(b, [190, 410, 1742, 410, 1690, 660, 1560, 880, 380, 880, 236, 680], P)
	for x in [560, 950, 1340]: flat(b, [x - 13, 400, x + 13, 400, x + 11, 884, x - 11, 884], I)
	b.xf = Transform2D(0, Vector2(0.8, 0.8), 0, Vector2(318, 878)); 
	var e := at(326, 880, 0.78); c_ebbe(e)
	var n := at(700, 880, 0.82); c_nan(n)
	var c := at(1090, 880, 0.74); c_clement(c)
	icon("clock", 486, 880, 0.9, I, P); icon("powder", 486, 752, 0.8, I, P)
	icon("rum", 868, 880, 0.9, I, P); icon("medicine", 868, 746, 0.8, I, P)
	icon("map", 1244, 880, 0.9, I, P); icon("silk", 1232, 788, 0.8, I, P)
	icon("timber", 1430, 880, 1.0, I, P); icon("gun", 1446, 760, 0.85, I, P); icon("ruby", 1566, 868, 0.8, I, P); icon("coins", 1580, 780, 0.8, I, P)
	say("Mine", 1426, 500, 34, R)
	say("13 coins", 820, 120, 48, P)
	say("Rum goes in my crate.", 392, 300, 30, P)

func _go() -> void:
	for i in 3:
		sheet = Sheet.new()
		[lamp, close, hold][i].call()
		var v := SubViewport.new()
		v.size = Vector2i(1920, 1080)
		v.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		root.add_child(v); v.add_child(sheet)
		for k in 4: await process_frame
		await RenderingServer.frame_post_draw
		v.get_texture().get_image().save_png(OS.get_cmdline_user_args()[0] + "/layout%d.png" % (i + 1))
		v.queue_free()
	quit()

func stubble(b: Block, x0: float, x1: float, y0: float, y1: float, n: int, taper := 0.0) -> void:
	for i in n:
		var t := b.rng.randf()
		var y := lerpf(y0, y1, t)
		var x := lerpf(x0 + (x1 - x0) * taper * t, x1, b.rng.randf())
		b.cut(PackedVector2Array([Vector2(x, y), Vector2(x + 1, y + 9)]), 5, 2)

# ---------------- C
func c_ebbe(b: Block) -> void:
	for s in [-1, 1]:
		b.slab([s * 26, -150, s * 84, -150, s * 74, -16, s * 34, -16], P, 6)
		for y in ([-120, -90, -60] if s < 0 else [-120, -90]): b.line([s * 30, y, s * 80, y - 2], 8, 8)
		flat(b, [s * 24, -28, s * 84, -28, s * 112, 4, s * 22, 4], I)
	flat(b, [-132, -120, -150, -330, -112, -410, 112, -410, 150, -330, 132, -120], I)
	b.line([0, -390, 2, -130], 5, 5, P)
	b.slab([-150, -326, -20, -290, 118, -300, 116, -256, -20, -244, -156, -268], I, 5)
	b.line([-150, -322, -20, -288, 114, -298], 5, 5, P); b.line([-150, -266, -20, -242, 112, -254], 5, 5, P)
	b.blob([96, -308, 136, -304, 140, -262, 100, -256], P, 6)
	b.blob([-140, -270, -106, -280, -92, -246, -128, -232], P, 6)
	b.blob([120, -318, 146, -342, 172, -322, 162, -292, 130, -292], R, 6)
	for s in [-1, 1]:
		dot(b, s * 58, -480, 20); dot(b, s * 58, -480, 14, P); dot(b, s * 70, -468, 15); dot(b, s * 70, -468, 10, P)
	b.slab([-52, -410, -56, -520, -40, -544, 40, -546, 54, -520, 52, -410], P, 7)
	stubble(b, -46, 46, -452, -418, 26)
	b.slab([-68, -424, 66, -426, 72, -398, -72, -396], P, 6)
	b.line([-36, -502, 34, -502], 9, 9); dot(b, -18, -488, 5); dot(b, 18, -488, 5)
	b.line([2, -496, 10, -480, 0, -470, 10, -460, -8, -458], 5, 5)
	b.line([-16, -434, 16, -434], 5, 5)

func c_nan(b: Block) -> void:
	for s in [-1, 1]: flat(b, [s * 20, -30, s * 70, -30, s * 96, 4, s * 18, 4], I)
	flat(b, [-170, -22, -150, -130, -110, -250, -70, -320, 70, -320, 110, -250, 150, -130, 170, -22], R)
	b.slab([-84, -36, -56, -250, 56, -250, 84, -36], P, 6)
	# one fist on her hip, pan on her shoulder
	b.slab([-74, -314, -172, -250, -104, -178, -84, -204, -124, -248, -60, -276], R, 7)
	b.blob([-116, -206, -84, -214, -72, -184, -104, -172], P, 6)
	b.line([150, -250, 176, -420], 22, 18); 
	b.blob([110, -470, 150, -520, 214, -516, 240, -460, 210, -410, 144, -412], I, 6)
	b.edge(b.whittle(Block.curve(Block.pts([130, -468, 160, -502, 206, -500, 222, -460, 200, -428, 152, -430]))), 6, true, P)
	b.slab([72, -314, 128, -250, 150, -278, 170, -250, 134, -204, 60, -262], R, 7)
	b.blob([136, -280, 166, -286, 176, -254, 146, -244], P, 6)
	b.blob([-66, -318, -86, -366, -62, -412, 0, -422, 62, -412, 86, -366, 66, -318, 0, -300], P, 7)
	flat(b, [-80, -376, -60, -424, 0, -444, 60, -424, 80, -376, 0, -398], I, true)
	b.blob([-50, -430, -84, -462, -106, -444, -70, -418], I, 4)
	for d in [[-44, -406], [-8, -424], [32, -412]]: dot(b, d[0], d[1], 5, P)
	dot(b, -28, -368, 10); dot(b, -28, -368, 6, P); dot(b, 28, -368, 6)
	b.blob([-12, -358, 0, -368, 12, -358, 12, -344, 0, -338, -12, -344], P, 5)
	b.line([-30, -322, 0, -330, 30, -320], 6, 6)

func c_clement(b: Block) -> void:
	for s in [-1, 1]:
		b.slab([s * 14, -200, s * 46, -200, s * 24, -110, s * 44, -16, s * 18, -16, s * 4, -108], P, 6)
		flat(b, [s * 12, -26, s * 46, -26, s * 78, 4, s * 10, 4], I)
	b.slab([-96, -130, -70, -300, -56, -392, 56, -392, 70, -300, 96, -130, 30, -140, 0, -210, -30, -140], P, 8)
	for y in [-340, -300, -260]: dot(b, 12, y, 6, R)
	# map, wrong way up
	b.slab([-56, -376, -128, -300, -104, -250, -80, -262, -92, -296, -44, -326], P, 7)
	b.slab([56, -376, 128, -300, 104, -250, 80, -262, 92, -296, 44, -326], P, 7)
	b.slab([-96, -300, 96, -304, 90, -218, -92, -214], P, 7)
	flat(b, [-90, -296, -10, -298, 4, -262, -14, -220, -86, -220], R)
	var keep := b.xf
	b.xf = b.xf * Transform2D(PI, Vector2(78, -272)); Letters.put(b, "Mud", Vector2.ZERO, 14); b.xf = keep
	b.blob([-108, -272, -84, -280, -78, -254, -102, -248], P, 5); b.blob([84, -280, 108, -272, 102, -248, 78, -254], P, 5)
	b.blob([-74, -376, -92, -430, -80, -470, -92, -520, -60, -574, -22, -592, 0, -574, 22, -592, 60, -574, 92, -520, 80, -470, 92, -430, 74, -376, 0, -392], P, 8)
	for s in [-1, 1]:
		for y in [-514, -466, -418]: b.line([s * 84, y, s * 62, y + 12, s * 44, y], 6, 3)
	flat(b, [-38, -384, -40, -520, 0, -540, 40, -520, 38, -384], I)
	b.slab([-26, -404, -30, -514, 28, -516, 26, -404, 0, -390], P, 5)
	b.slab([-26, -398, 26, -398, 34, -372, 0, -358, -34, -370], R, 6)
	dot(b, -13, -492, 5); dot(b, 13, -492, 5)
	b.slab([0, -490, -88, -448, 4, -454], P, 6)
	b.line([0, -432, 14, -434], 5, 5)
