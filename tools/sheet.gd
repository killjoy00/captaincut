extends Node2D
## Lays out one review picture.

var kind := "moods"
var args: PackedStringArray


func sheet_size() -> Vector2i:
	match kind:
		"moods": return Vector2i(1860, 1300)
		"items": return Vector2i(1500, 620)
		"faces": return Vector2i(2880, 1450)
		"black": return Vector2i(1920, 900)
	return Vector2i(1920, 1080)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, sheet_size()), Palette.PAPER)
	match kind:
		"moods": _moods(args[0])
		"items": _items()
		"faces": _faces()
		"black": _black()
		"one_black": Stars.body(args[0], "suspicious", Transform2D(0, Vector2(350, 640))).stamp_black(self)


func _moods(who: String) -> void:
	for i in 6:
		var at := Vector2(310 + (i % 3) * 620, 600 + (i / 3) * 640)
		_bust(who, Face.MOODS[i], Transform2D(0, at))


func _bust(who: String, mood: String, xf: Transform2D) -> void:
	draw_colored_polygon(xf * PackedVector2Array([Vector2(-300, -590), Vector2(300, -590), Vector2(300, 0), Vector2(-300, 0)]), Palette.BLUE)
	Stars.body(who, mood, xf).stamp(self)
	draw_colored_polygon(xf * PackedVector2Array([Vector2(-300, 0), Vector2(300, 0), Vector2(300, 45), Vector2(-300, 45)]), Palette.PAPER)
	Stars.hands(who, mood, xf).stamp(self)


func _items() -> void:
	for i in Items.ALL.size():
		var b := Block.new(hash(Items.ALL[i]))
		b.xf = Transform2D(0, Vector2(1.15, 1.15), 0, Vector2(160 + (i % 5) * 295, 240 + (i / 5) * 290))
		Items.draw(b, Items.ALL[i])
		b.stamp(self)


## All eighteen, one row each star.
func _faces() -> void:
	for row in 3:
		var who := Stars.ORDER[row]
		for i in 6:
			var xf := Transform2D(0, Vector2(0.6, 0.6), 0, Vector2(225 + i * 480, 392 + row * 450))
			_bust(who, Face.MOODS[i], xf)
			var b := Block.new(row * 10 + i)
			if row == 2:
				Letters.put(b, Face.MOODS[i], Vector2(46 + i * 480, 1424), 17)
			b.stamp(self)


## Solid black, full size, then in color and black at the size of a thumbnail.
func _black() -> void:
	for i in 3:
		var who := Stars.ORDER[i]
		var xf := Transform2D(0, Vector2(330 + i * 630, 610))
		Stars.body(who, "suspicious", xf).stamp_black(self)
	draw_rect(Rect2(0, 604, 1920, 6), Palette.INK)
	for i in 6:
		var who := Stars.ORDER[i % 3]
		var k := 0.22 if i < 3 else 0.12
		var at := Vector2(110 + (i % 3) * 140 + (0 if i < 3 else 470), 800)
		var small := Transform2D(0, Vector2(k, k), 0, at)
		Stars.body(who, "suspicious", small).stamp_black(self)
		small.origin.x += 930
		Stars.body(who, "suspicious", small).stamp(self)
		Stars.hands(who, "suspicious", small).stamp(self)
