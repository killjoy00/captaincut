class_name Items
## Ten things off somebody else's ship. Each stands on (0, 0) and is about
## 150 wide. Every one has something wrong with it.

const ALL: Array[String] = ["ruby", "coins", "rum", "silk", "powder", "medicine", "timber", "map", "clock", "gun"]


static func draw(b: Block, what: String) -> void:
	match what:
		"ruby": _ruby(b)
		"coins": _coins(b)
		"rum": _rum(b)
		"silk": _silk(b)
		"powder": _powder(b)
		"medicine": _medicine(b)
		"timber": _timber(b)
		"map": _map(b)
		"clock": _clock(b)
		"gun": _gun(b)


## Solid black where it blocks the light. Starts under the thing, never beside it.
static func _under(b: Block, x0: float, x1: float, y := 0.0) -> void:
	var far := x1 - (x1 - x0) * b.rng.randf_range(0.15, 0.4)
	b.fill(b.whittle(Block.pts([x0 - 46, y - 5, x0 + 4, y - 12, far - 16, y - 7, far, y - 1, far - 24, y + 6, x0, y + 9, x0 - 40, y + 7]), true, 11, 1.8), Palette.INK)


static func _ruby(b: Block) -> void:
	# a pendant with the chain snapped, face up
	b.fill(b.whittle(Block.pts([-34, -2, 0, 12, 40, 6, 58, -14, 44, -30, -20, -16]), true, 10, 2), Palette.INK)
	var links := [[-8, -84], [-20, -96], [-37, -100], [-54, -94], [-66, -80], [-70, -62], [-80, -46], [-96, -38], [-111, -28]]
	for i in links.size():
		var r := 8.5
		var a: float = i * 1.3
		var c := Vector2(links[i][0], links[i][1])
		var u := Vector2.from_angle(a) * r
		var v := u.orthogonal() * 0.55
		b.edge(b.whittle(Block.curve(PackedVector2Array([c - u, c - v, c + u, c + v])), true, 6, 0.6), 4.5)
	# setting
	b.slab([-34, -66, -14, -82, 22, -82, 44, -64, 46, -24, 24, -4, -14, -4, -36, -24], Palette.PAPER, 8)
	for k in [[-32, -44], [44, -44], [4, -80], [4, -5]]:
		b.line([k[0] - 4, k[1], k[0] + 4, k[1] + 1], 9, 8)
	# table cut stone
	b.slab([-23, -59, -9, -71, 17, -71, 33, -57, 34, -29, 19, -15, -9, -15, -24, -29], Palette.BRICK, 6)
	b.edge(b.whittle(Block.pts([-11, -52, 17, -54, 21, -34, 13, -28, -9, -29])), 4)
	for r in [[-11, -52, -22, -61], [17, -54, 30, -60], [21, -34, 33, -28], [13, -28, 18, -16], [-9, -29, -12, -16]]:
		b.line(r, 3.5, 4)
	b.fill(Block.pts([13, -28, 21, -34, 33, -29, 19, -16]), Palette.INK)


static func _coins(b: Block) -> void:
	# one of Ebbe's, by the look of it: heel, toe, and full to the ankle
	_under(b, 20, 74, 2)
	var sock := [-22, -118, 24, -124, 30, -84, 36, -56, 74, -46, 104, -30, 108, -8, 88, 4, 30, 6, -14, 4, -34, -18, -32, -50, -22, -78]
	b.margin(sock, 5)
	b.blob(sock, Palette.BLUE, 8)
	# heel and toe knitted in whatever was left
	b.fill(b.whittle(Block.curve(Block.pts([-32, -40, -14, -34, 2, -14, 4, 4, -14, 3, -33, -16])), true, 9, 1), Palette.PAPER)
	b.fill(b.whittle(Block.curve(Block.pts([74, -45, 104, -30, 107, -8, 88, 3, 76, 4, 70, -20])), true, 9, 1), Palette.PAPER)
	b.line([-32, -40, -12, -34, 4, -14, 5, 5], 4, 4)
	b.line([75, -46, 69, -20, 76, 4], 4, 4)
	b.edge(b.whittle(Block.curve(Block.pts(sock))), 7)
	b.line([-24, -108, 0, -106, 26, -112], 4, 5)
	for x in [-14, -4, 6, 16]:
		b.line([x, -120, x + 1, -110], 4, 3)
	# lumps of money showing through
	for l in [[-6, -78, 14, -86, 24, -74], [2, -58, 20, -66, 30, -54], [18, -30, 38, -38, 52, -26], [30, -14, 46, -20, 60, -10]]:
		b.line(l, 3, 5)
	# darned
	b.line([-20, -70, -6, -62], 4, 3)
	b.line([-20, -62, -8, -70], 4, 3)
	for c in [[-56, -112, 20], [-44, -6, 22], [-74, 8, 22], [-58, -14, 21], [-94, -4, 20]]:
		if c[1] > -50:
			_coin(b, Vector2(c[0], c[1]), c[2])
	b.fill(Block.curve(Block.pts([-21, -118, 4, -126, 24, -123, 4, -115])), Palette.INK)
	_coin(b, Vector2(2, -124), 17)


static func _coin(b: Block, at: Vector2, r: float) -> void:
	var p := []
	for i in 11:
		var a := i * TAU / 11.0
		p.append(at.x + cos(a) * r * b.rng.randf_range(0.95, 1.05))
		p.append(at.y + sin(a) * r * 0.56)
	var edge := Block.curve(Block.pts(p))
	var under := edge.duplicate()
	for i in under.size():
		under[i] += Vector2(0, 6)
	b.fill(under, Palette.INK)
	b.fill(edge, Palette.PAPER)
	b.edge(edge, 4.5)
	b.line([at.x - r * 0.3, at.y + 3, at.x - r * 0.1, at.y - r * 0.28, at.x + r * 0.3, at.y - 2], 3.5, 2)


static func _rum(b: Block) -> void:
	_under(b, 26, 78)
	b.blob([26, -92, 54, -98, 66, -78, 56, -56, 38, -50, 36, -60, 48, -68, 50, -82, 28, -80], Palette.PAPER, 6)
	var jug := [-16, -112, 18, -112, 20, -94, 42, -74, 48, -36, 38, -4, 0, 4, -38, -2, -52, -34, -46, -70, -20, -92]
	b.blob(jug, Palette.PAPER, 8)
	# brown glaze only reaches halfway
	b.fill(b.whittle(Block.curve(Block.pts([-18, -110, 18, -110, 20, -92, 40, -74, 46, -52, 30, -46, 20, -30, 8, -46, -14, -48, -24, -28, -34, -48, -50, -46, -44, -70, -20, -92])), true, 12, 2), Palette.BRICK, Block.SLIP_RED)
	# the potter's thumb, round and round
	for y in [[-84, 30], [-68, 40], [-50, 44], [-32, 44], [-16, 40]]:
		b.line([y[1] * 0.1, y[0] + 7, y[1] * 0.6, y[0] + 5, y[1], y[0] - 1], 1, 6)
	b.line([-38, -20, -14, -13, 8, -13], 1, 4)
	b.edge(b.whittle(Block.curve(Block.pts(jug))), 7)
	b.line([-18, -96, 0, -92, 20, -96], 3, 5)
	b.slab([-10, -134, 12, -132, 12, -110, -10, -112], Palette.PAPER, 6)
	b.line([-6, -124, 6, -122], 3, 2)


static func _silk(b: Block) -> void:
	# half off its board and over the edge
	_under(b, 50, 110, 0)
	b.slab([-30, -78, 96, -92, 102, -30, -24, -14], Palette.BRICK, 8)
	b.slab([96, -92, 112, -84, 118, -26, 102, -30], Palette.PAPER, 6)
	for y in [-74, -60, -46]:
		b.line([99, y - 4, 115, y + 3], 3, 4)
	b.line([0, -72, 90, -82], 2, 5)
	b.line([4, -36, 60, -40], 5, 1)
	var fall := [-36, -80, 6, -84, 14, -54, 24, -22, 40, 4, 34, 36, 44, 70, 14, 76, -6, 66, -34, 80, -58, 68, -92, 76, -86, 40, -96, 10, -76, -16, -58, -44]
	b.blob(fall, Palette.BRICK, 8)
	# long folds, fat where they turn over
	for f in [[-22, -74, -34, -30, -58, 10, -56, 60], [-4, -74, -10, -20, -26, 20, -20, 64], [6, -60, 10, -14, 14, 26, 8, 66]]:
		b.line(f, 4, 13)
	for f in [[-42, -46, -66, 0, -74, 50], [-14, -40, -38, 16, -42, 60], [16, -36, 26, 10, 26, 56]]:
		b.line(f, 1, 6)
	b.line([-90, 72, -58, 66, -34, 77, -6, 63, 14, 73, 42, 67], 5, 6, Palette.PAPER)


static func _powder(b: Block) -> void:
	_under(b, 36, 92)
	var keg := [-46, -102, 0, -108, 46, -102, 58, -56, 46, -6, 0, 4, -46, -6, -60, -54]
	b.blob(keg, Palette.PAPER, 8)
	b.fill(b.whittle(Block.curve(Block.pts([30, -100, 46, -100, 58, -56, 46, -6, 30, -3, 42, -54])), true, 12, 1.5), Palette.INK)
	# staves and their grain, long cuts with the curve
	for s in [[-30, -92, -40, -52, -30, 0], [-10, -92, -14, -50, -10, 2], [12, -92, 16, -50, 12, 2]]:
		b.line(s, 5, 4)
	for s in [[-40, -84, -50, -54, -42, -24], [-20, -80, -27, -50, -22, -10], [2, -86, 2, -56, 0, -20], [24, -88, 29, -58, 25, -16], [-2, -60, -4, -30, -4, -12]]:
		b.line(s, 1, 3.5)
	# hoops, one slipped
	b.fill(b.whittle(Block.pts([-54, -84, 0, -78, 54, -84, 56, -72, 0, -66, -57, -72])), Palette.BLUE, Block.SLIP_BLUE * 0.5)
	b.line([-54, -84, 0, -78, 54, -84], 4, 5)
	b.line([-57, -72, 0, -66, 56, -72], 5, 6)
	b.fill(b.whittle(Block.pts([-57, -28, 0, -14, 56, -34, 53, -22, 0, -1, -54, -15])), Palette.BLUE, Block.SLIP_BLUE * 0.5)
	b.line([-57, -28, 0, -14, 56, -34], 4, 5)
	b.line([-54, -15, 0, -1, 53, -22], 5, 6)
	# lid knocked in
	b.blob([-46, -102, 0, -112, 46, -102, 0, -92], Palette.INK, 5)
	b.slab([-34, -104, 14, -124, 26, -114, -20, -96], Palette.PAPER, 6)
	b.line([-18, -104, 10, -116], 2, 3)
	# and it leaks
	b.fill(b.whittle(Block.curve(Block.pts([-104, 10, -84, -4, -60, -14, -44, -2, -28, 10, -60, 15])), true, 7, 2.5), Palette.INK)
	b.chips(Block.pts([-126, 2, -96, -8, -90, 18, -120, 18]), 12, 4, Palette.INK)


static func _medicine(b: Block) -> void:
	_under(b, 62, 122)
	# lid back on one hinge
	b.slab([-66, -66, -76, -120, 52, -132, 64, -70], Palette.BLUE, 8)
	b.slab([-54, -72, -62, -110, 40, -120, 50, -74], Palette.INK, 4)
	# what's left inside
	b.blob([-50, -58, -50, -84, -42, -90, -42, -104, -30, -104, -30, -90, -22, -84, -22, -58], Palette.PAPER, 6)
	b.line([-44, -98, -30, -98], 5, 5)
	b.slab([-46, -78, -26, -78, -26, -64, -46, -64], Palette.BRICK, 3)
	b.blob([-14, -58, -16, -78, 0, -88, 16, -78, 14, -58], Palette.PAPER, 6)
	b.line([-4, -74, 6, -78, 8, -68, -2, -66], 4, 2)
	b.slab([24, -58, 22, -94, 32, -108, 42, -94, 44, -58], Palette.BLUE, 6)
	b.line([28, -90, 38, -90], 4, 4)
	# box
	b.slab([-72, -64, 66, -66, 62, 2, -68, 4], Palette.BLUE, 8)
	b.line([-70, -48, 64, -50], 4, 5)
	b.fill(b.whittle(Block.pts([64, -47, 50, -46, 46, -20, 50, -1, 62, 0])), Palette.INK)
	b.line([-64, -26, -10, -24, 44, -28], 5, 4)
	b.line([-58, -36, -30, -35], 3, 1)
	b.line([14, -14, 40, -14], 3, 1)
	b.line([-54, -10, -20, -12], 1, 3)
	b.slab([-12, -56, 8, -57, 7, -34, -10, -33], Palette.PAPER, 5)
	b.line([-3, -48, -2, -40], 5, 3)
	# bone saw, left out
	b.slab([-120, 14, -112, -4, -96, -6, -92, 4, -106, 18], Palette.BRICK, 5)
	b.slab([-96, -4, 0, 4, 2, 14, -94, 8], Palette.PAPER, 5)
	for i in 9:
		var x := -86.0 + i * 10.0
		b.line([x, 11 + i * 0.6, x + 4, 18 + i * 0.6], 5, 1)


static func _timber(b: Block) -> void:
	# sawn ends toward us, so it can't be anything but planks
	b.fill(b.whittle(Block.pts([-96, 2, -20, 12, 120, 4, 130, -14, 100, -26]), true, 14, 2), Palette.INK)
	for p in [[-6, -8, 0], [10, -38, 1], [-14, -68, 2]]:
		var x: float = p[0]
		var y: float = p[1]
		var long: float = [118, 98, 126][p[2]]
		# top face running away to the right
		b.slab([-92 + x, y - 14, -20 + x, y - 42, long + x, y - 50, long + 6 + x, y - 40, -18 + x, y - 14], Palette.PAPER, 6)
		b.line([-60 + x, y - 20, 0 + x, y - 36, 80 + x, y - 44], 1, 4)
		b.line([-10 + x, y - 24, 60 + x, y - 36], 4, 1)
		# long side
		b.slab([-18 + x, y - 14, long + 6 + x, y - 40, long + 4 + x, y - 18, -18 + x, y + 10], Palette.PAPER, 6)
		b.line([0 + x, y - 4, 50 + x, y - 14, long - 14 + x, y - 24], 6, 1)
		b.line([10 + x, y + 1, 60 + x, y - 8], 3, 1)
		# end grain
		b.slab([-94 + x, y - 14, -18 + x, y - 15, -17 + x, y + 10, -93 + x, y + 11], Palette.PAPER, 8)
		b.line([-84 + x, y + 7, -76 + x, y - 5, -56 + x, y - 9, -36 + x, y - 4, -28 + x, y + 7], 4, 4)
		b.line([-70 + x, y + 7, -62 + x, y, -50 + x, y, -42 + x, y + 7], 4, 3)
	b.line([-66, -76, -62, -60], 5, 2)
	# one nail nobody pulled
	b.line([52, -116, 55, -134], 5, 5)
	b.line([47, -136, 63, -134], 7, 6)


static func _map(b: Block) -> void:
	# hangs over the edge of the table. Clement has it the wrong way up
	var sheet := [-104, -72, -30, -78, 78, -70, 100, 0, 92, 22, 98, 46, 40, 50, 28, 40, 12, 52, -100, 48, -112, 20, -118, -4]
	b.fill(b.whittle(Block.pts([-112, 0, 100, 0, 116, 12, 106, 60, -90, 62]), true, 12, 1.5), Palette.INK)
	b.slab(sheet, Palette.PAPER, 8)
	# sea down one side, coast that somebody guessed
	var coast := [-10, -76, -26, -58, 2, -46, -14, -30, 12, -18, 4, 2, 22, 10, 6, 24, 20, 40, 12, 51]
	var sea := [-101, -69, -30, -75] + coast + [-97, 45, -109, 20, -115, -4]
	b.fill(b.whittle(Block.pts(sea), true, 14, 2), Palette.BLUE, Block.SLIP_BLUE)
	b.cut(b.whittle(Block.pts(coast), false, 7, 1.5), 6, 6)
	for k in 2:
		var ghost := []
		for i in range(0, coast.size(), 2):
			ghost.append(coast[i] - 9 - k * 9)
			ghost.append(coast[i + 1])
		var g := b.whittle(Block.pts(ghost), false, 9, 1.5)
		for i in range(0, g.size() - 3, 5):
			b.cut(g.slice(i, i + 3), 3, 1)
	var words: Array = Words.all().map
	var keep := b.xf
	b.xf = b.xf * Transform2D(PI + 0.06, Vector2(-34, -30))
	Letters.put(b, words[0], Vector2.ZERO, 11)
	b.xf = keep * Transform2D(PI - 0.1, Vector2(76, 14))
	Letters.put(b, words[1], Vector2.ZERO, 11)
	b.xf = keep
	for r in [[-70, 14], [-52, 24], [-76, 32]]:
		b.line([r[0] - 6, r[1] - 4, r[0] + 6, r[1] + 4], 4, 3)
		b.line([r[0] + 5, r[1] - 5, r[0] - 5, r[1] + 5], 4, 3)
	# bend where it goes over, and one crease
	b.line([-116, 0, -30, 5, 40, 1, 98, 4], 3, 6)
	b.line([44, -74, 52, 0], 2, 4)
	b.line([24, -52, 60, -46, 84, -52], 3, 2, Palette.BRICK)


static func _clock(b: Block) -> void:
	_under(b, 44, 96)
	# door hangs open
	b.slab([52, -112, 78, -88, 74, -4, 52, -20], Palette.BLUE, 7)
	b.line([62, -86, 60, -30], 4, 3)
	# gable, with the knob snapped off
	b.slab([-58, -116, -46, -132, -10, -156, -6, -168, 8, -168, 10, -157, 50, -134, 60, -118], Palette.INK, 7)
	b.line([-36, -128, 0, -148, 38, -130], 3, 5, Palette.PAPER)
	b.slab([-48, -118, 50, -120, 52, -14, -48, -10], Palette.PAPER, 8)
	b.fill(b.whittle(Block.pts([51, -117, 41, -116, 44, -60, 40, -16, 51, -14])), Palette.INK)
	var dial := b.blob([-36, -66, -26, -96, 0, -106, 26, -96, 34, -68, 26, -40, 0, -30, -26, -40], Palette.PAPER, 7)
	for i in 12:
		var v := Vector2.from_angle(i * TAU / 12.0 + 0.05)
		var c := Vector2(-1, -68)
		b.cut(PackedVector2Array([c + v * Vector2(31, 33), c + v * Vector2(22, 24)]), 5, 3)
	b.chips(dial, 3, 4, Palette.INK)
	# only ever had the one hand
	b.line([4, -56, -4, -72, -16, -86], 4, 8)
	b.fill(Block.pts([-25, -95, -8, -88, -14, -78, -23, -80]), Palette.INK)
	b.slab([-60, -14, 62, -18, 66, 2, -62, 6], Palette.INK, 6)
	b.line([-50, -4, 20, -6], 3, 5, Palette.PAPER)


static func _gun(b: Block) -> void:
	_under(b, 30, 104, 4)
	# sawn off with the bit of rail it was bolted to
	b.slab([-64, -20, 60, -24, 66, 8, -60, 12], Palette.PAPER, 7)
	b.line([-54, -6, 0, -4, 52, -8], 3, 5)
	b.line([-30, 4, 20, 3], 1, 4)
	b.slab([-12, -28, 26, -30, 24, -16, -10, -14], Palette.INK, 5)
	b.slab([-2, -52, 16, -52, 14, -24, 0, -24], Palette.INK, 5)
	# thick at the back, where the bang is
	b.slab([-88, -122, -50, -126, 30, -140, 78, -142, 96, -118, 98, -80, 82, -54, 32, -50, -50, -72, -88, -76], Palette.INK, 7)
	b.blob([92, -114, 112, -118, 124, -100, 114, -84, 94, -86], Palette.INK, 6)
	b.line([98, -108, 112, -108], 3, 4, Palette.PAPER)
	b.line([-44, -116, 24, -130, 70, -130], 3, 7, Palette.PAPER)
	b.rake(Block.pts([-46, -78, 34, -60, 78, -64, 86, -80, 30, -78, -46, -92]), 0.12, 7, 3.5, Palette.PAPER, 0.6, 24)
	for r in [[-24, -124, -20, -72], [36, -138, 40, -54], [66, -140, 70, -56]]:
		b.line(r, 5, 5, Palette.PAPER)
	# fork it swings on, up over the side
	b.slab([-10, -104, 8, -106, 12, -62, 22, -48, -8, -46, -12, -66], Palette.PAPER, 6)
	b.blob([-10, -104, 0, -114, 12, -104, 10, -90, -8, -90], Palette.PAPER, 6)
	b.fill(b.whittle(Block.pts([-4, -102, 4, -102, 5, -95, -3, -95]), true, 5, 1), Palette.INK)
	# the hole, looking at you
	b.blob([-114, -100, -106, -128, -88, -134, -72, -122, -68, -98, -76, -74, -92, -64, -108, -74], Palette.PAPER, 8)
	b.blob([-104, -100, -98, -116, -88, -120, -79, -112, -77, -98, -83, -82, -92, -78, -101, -86], Palette.INK, 4)
	# touch hole, still smoking black
	b.line([54, -142, 50, -156, 58, -164], 6, 2)
	# two shot to go with it
	for at: Array in [[-92, 0, 20], [-118, 10, 18]]:
		var ball := []
		for i in 9:
			ball.append(at[0] + cos(i * TAU / 9.0) * at[2])
			ball.append(at[1] - 6 + sin(i * TAU / 9.0) * at[2])
		b.blob(ball, Palette.INK, 5)
		b.line([at[0] - 11, at[1] - 10, at[0] - 6, at[1] - 17, at[0] + 1, at[1] - 19], 2, 5, Palette.PAPER)
