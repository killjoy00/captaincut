extends Node2D
## Step 1 screen. Click a star: their face changes and they say something.

const STEP := 1.0 / 8.0
const SCALE := {"ebbe": 0.94, "clement": 0.94, "nan": 0.9}
const SEATS := {"ebbe": Vector2(322, 562), "clement": Vector2(1290, 562), "nan": Vector2(814, 562)}
## Where each thing was dropped, and how big it is. Back to front.
const LOOT := {
	"timber": [196, 742, 1.18], "medicine": [672, 706, 1.14], "gun": [1114, 726, 1.12],
	"powder": [1510, 724, 1.2], "clock": [1508, 598, 0.9], "rum": [792, 752, 1.04],
	"map": [600, 784, 1.2], "ruby": [418, 806, 1.05], "coins": [906, 814, 1.02], "silk": [1240, 772, 1.1],
}
const CRATES: Array[Vector2] = [Vector2(268, 1034), Vector2(664, 1050), Vector2(1106, 1030), Vector2(1590, 1052)]
## Where a slip is pinned on the wall, how wide it may run, and who it points at.
const SLIPS := {
	"ebbe": [Vector2(614, 134), 262.0, Vector2(450, 292)],
	"nan": [Vector2(832, 104), 590.0, Vector2(838, 136)],
	"clement": [Vector2(1700, 322), 300.0, Vector2(1492, 262)],
}
const TILT: Array[float] = [0.012, -0.035, 0.018, 0.05]

var mood := {"ebbe": 3, "nan": 2, "clement": 5}
var said := {"ebbe": {}, "nan": {}, "clement": {}}
## Steps left in a snap, counted down at eight a second.
var snap := {"ebbe": 0, "nan": 0, "clement": 0}
var shut := {"ebbe": 0, "nan": 0, "clement": 0}
var before := {"ebbe": 3, "nan": 2, "clement": 5}
var line := ""
var step := 0
var _late := 0.0
var _cuts := {}
var _still: Array[Block] = []
var _front: Array[Block] = []
var _slip: Block
var _luck := RandomNumberGenerator.new()


func _ready() -> void:
	_luck.seed = 4
	var b := Block.new(11)
	Room.wall(b)
	_still.append(b)
	b = Block.new(12)
	Room.floor_boards(b)
	Room.table(b)
	_front.append(b)
	for what: String in LOOT:
		b = Block.new(hash(what))
		var spot: Array = LOOT[what]
		b.xf = Transform2D(0, Vector2(spot[2], spot[2]), 0, Vector2(spot[0], spot[1]))
		Items.draw(b, what)
		_front.append(b)
	b = Block.new(31)
	b.xf = Transform2D(0.03, Vector2(1412, 812))
	Room.bell(b)
	_front.append(b)
	b = Block.new(32)
	b.xf = Transform2D(-0.05, Vector2(1724, 712))
	Room.note(b, Words.all().note)
	_front.append(b)
	for i in 4:
		b = Block.new(40 + i)
		b.xf = Transform2D(TILT[i], CRATES[i])
		Room.crate(b, i)
		_front.append(b)


func _process(delta: float) -> void:
	_late += delta
	if _late < STEP:
		return
	_late = fmod(_late, STEP)
	tick()


## One eighth of a second.
func tick() -> void:
	step += 1
	for who: String in SEATS:
		snap[who] = maxi(snap[who] - 1, 0)
		if shut[who] > 0:
			shut[who] -= 1
		elif _luck.randf() < 0.025:
			shut[who] = 1
	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var who := star_at(get_canvas_transform().affine_inverse() * event.position)
		if who != "":
			poke(who)


func star_at(at: Vector2) -> String:
	var near := SEATS.keys()
	near.reverse()
	for who: String in near:
		if _cut(who, mood[who], 0, false)[0].covers(at) or _cut(who, mood[who], 0, false)[1].covers(at):
			return who
	return ""


func poke(who: String) -> void:
	before[who] = mood[who]
	mood[who] = (mood[who] + 1) % Face.MOODS.size()
	var now: String = Face.MOODS[mood[who]]
	var choices := Words.lines(who, now)
	var turn: int = said[who].get(now, 0)
	said[who][now] = turn + 1
	speak(who, choices[turn % choices.size()])
	snap[who] = 3
	queue_redraw()


func speak(who: String, text: String) -> void:
	line = text
	_slip = Block.new(hash(text))
	var pin: Array = SLIPS[who]
	_slip.xf = Transform2D(_slip.rng.randf_range(-0.02, 0.02), pin[0])
	Room.slip(_slip, text, pin[1], pin[2] - pin[0])


func _cut(who: String, m: int, print_no: int, blink: bool) -> Array:
	var key := "%s %d %d %s" % [who, m, print_no, blink]
	if not _cuts.has(key):
		var xf := Transform2D(0, Vector2(SCALE[who], SCALE[who]), 0, SEATS[who])
		Face.shut = blink
		_cuts[key] = [Stars.body(who, Face.MOODS[m], xf, print_no), Stars.hands(who, Face.MOODS[m], xf, print_no)]
		Face.shut = false
	return _cuts[key]


func _draw() -> void:
	for b in _still:
		b.stamp(self)
	var pairs := {}
	for who: String in SEATS:
		var s: int = snap[who]
		# old face ducks, new face jumps, new face lands
		var m: int = before[who] if s == 3 else mood[who]
		var lift: float = {3: 9.0, 2: -13.0, 1: 4.0, 0: 0.0}[s]
		pairs[who] = _cut(who, m, 1 if s > 0 else 0, shut[who] > 0 and s == 0)
		draw_set_transform(Vector2(0, lift))
		pairs[who][0].stamp(self)
	draw_set_transform(Vector2.ZERO)
	var flea := Block.new(9)
	flea.xf = Transform2D(0, Vector2(SCALE.clement, SCALE.clement), 0, SEATS.clement)
	Clement.flea(flea, step)
	flea.stamp(self)
	_front[0].stamp(self)
	for who: String in SEATS:
		pairs[who][1].stamp(self)
	if _slip:
		_slip.stamp(self)
	for i in range(1, _front.size()):
		_front[i].stamp(self)
