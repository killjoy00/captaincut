class_name Stars
## One place to ask for any star's drawing.

const ORDER: Array[String] = ["ebbe", "nan", "clement"]


static func _seed(who: String, mood: String, print_no: int) -> int:
	return hash(who) % 9000 + Face.MOODS.find(mood) * 101 + print_no * 17


static func body(who: String, mood: String, xf: Transform2D, print_no := 0) -> Block:
	var b := Block.new(_seed(who, mood, print_no))
	b.xf = xf
	match who:
		"ebbe": Ebbe.body(b, mood)
		"nan": Nan.body(b, mood)
		"clement": Clement.body(b, mood)
	return b


static func hands(who: String, mood: String, xf: Transform2D, print_no := 0) -> Block:
	var b := Block.new(_seed(who, mood, print_no) + 5)
	b.xf = xf
	match who:
		"ebbe": Ebbe.hands(b, mood)
		"nan": Nan.hands(b, mood)
		"clement": Clement.hands(b, mood)
	return b
