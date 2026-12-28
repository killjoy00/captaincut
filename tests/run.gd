extends SceneTree
## godot --headless --path . -s tests/run.gd

var bad := 0
var done := 0


func _init() -> void:
	_go.call_deferred()


func ok(fine: bool, what: String) -> void:
	done += 1
	if not fine:
		bad += 1
		print("FAIL  ", what)


func _go() -> void:
	_rules_work()
	_text()
	_source()
	_blocks()
	_screen()
	print("%d checks, %d failed" % [done, bad])
	quit(1 if bad else 0)


func _rules_work() -> void:
	for line in ["Every debt comes due, Captain.", "Gold fades, but loyalty endures.", "You've made a powerful enemy today.",
			"It's not greed, it's hunger.", "I want rum, silk and powder.", "Rum. Silk. Powder.", "Arr, that hurt.",
			"The clock \u2014 mine.", "I would like you to give me all of the rum now.", "This isn't theft. It's business."]:
		ok(not LineRules.faults(line).is_empty(), "rules let through: " + line)
	for line in ["That was my boot you sold.", "Eleven coins. I counted.", "I'm telling Bess.", "Sharp knife, that. Carry on."]:
		ok(LineRules.faults(line).is_empty(), "rules wrongly refuse: " + line)


func _text() -> void:
	var all := Words.all()
	var seen := {}
	ok(all.stars.size() == 3, "three stars")
	for who: String in all.stars:
		var s: Dictionary = all.stars[who]
		ok(s.facts.size() == 10, who + " has ten facts")
		for k in ["wants", "needs", "ambition", "secret"]:
			ok(s.get(k, "") != "", who + " has " + k)
		ok(s.lines.size() == 20, who + " has twenty lines")
		for mood in Face.MOODS:
			ok(Words.lines(who, mood).size() >= 3, "%s has lines for %s" % [who, mood])
		for l: Dictionary in s.lines:
			var why := LineRules.faults(l.say)
			ok(why.is_empty(), "%s: %s (%s)" % [who, l.say, ", ".join(why)])
			ok(not seen.has(l.say), "said twice: " + l.say)
			seen[l.say] = true
			ok(s.facts.has(l.from) or l.from in ["wants", "needs", "ambition", "secret"] or l.from.begins_with("event: "),
					"no source for: " + l.say)
			ok(l.face in Face.MOODS, "unknown face on: " + l.say)
			_can_print(l.say)
	# Nan tells, Clement asks. Hide the names and you can still say who it is
	var asks := {"nan": 0, "clement": 0}
	for who: String in asks:
		for l: Dictionary in all.stars[who].lines:
			asks[who] += int(l.say.contains("?"))
	ok(asks.nan <= 1, "Nan asks %d times, one is her limit" % asks.nan)
	ok(asks.clement >= 10, "Clement asks at least ten times (%d)" % asks.clement)
	for t: String in all.note + all.map + all.items.values():
		ok(LineRules.faults(t).is_empty(), "text: " + t)
		_can_print(t)
	ok(all.items.keys() == Items.ALL, "text and drawings name the same ten items")


func _can_print(t: String) -> void:
	for ch in t:
		ok(Letters.CUTS.has(ch), "no letter cut for '%s' in: %s" % [ch, t])


func _files(dir: String) -> Array[String]:
	var out: Array[String] = []
	for f in DirAccess.get_files_at(dir):
		out.append(dir.path_join(f))
	for d in DirAccess.get_directories_at(dir):
		if not d.begins_with(".") and d != "shots":
			out.append_array(_files(dir.path_join(d)))
	return out


func _source() -> void:
	var color := RegEx.create_from_string("\\bColor(8)?\\(|\\bColor\\.[A-Za-z]|\\bColor\\(?\"|#[0-9a-fA-F]{6}\\b|\\.(lightened|darkened|lerp_color|blend)\\(")
	var soft := RegEx.create_from_string("(?i)gradient|shader|blur|glow|stylebox|corner_radius|shadow|light2d|particles|modulate|antialias|\\bLabel\\b|\\bButton\\b|SystemFont|ThemeDB|load\\(\"[^\"]*\\.(png|svg|jpg|webp|ttf|otf)")
	for f in _files("res://"):
		var ext := f.get_extension().to_lower()
		ok(not ext in ["png", "jpg", "jpeg", "svg", "webp", "bmp", "tga", "ttf", "otf", "woff", "woff2", "gdshader", "exr"],
				"outside art or shader in project: " + f)
		if ext != "gd" or f.begins_with("res://tests"):
			continue
		var code := ""
		for row in FileAccess.get_file_as_string(f).split("\n"):
			if not row.strip_edges().begins_with("#"):
				code += row + "\n"
		if not f.ends_with("palette.gd"):
			ok(color.search(code) == null, "names its own color: " + f)
		ok(soft.search(code) == null, "soft effect: " + f)
		if f.begins_with("res://src"):
			ok(RegEx.create_from_string("Letters\\.put\\([^,]+, \"").search(code) == null, "words in code: " + f)


func _flat(b: Block, what: String) -> void:
	var stray := false
	for i in range(0, b.colors.size(), 3):
		# one color a triangle, so nothing can fade
		if not b.colors[i] in Palette.ALL or b.colors[i] != b.colors[i + 1] or b.colors[i] != b.colors[i + 2]:
			stray = true
	ok(not stray and not b.points.is_empty(), "flat palette color only: " + what)


func _blocks() -> void:
	ok(Palette.ALL.size() == 4, "four colors")
	for who in Stars.ORDER:
		var cuts := {}
		for mood in Face.MOODS:
			var b := Stars.body(who, mood, Transform2D.IDENTITY)
			_flat(b, who + " " + mood)
			_flat(Stars.hands(who, mood, Transform2D.IDENTITY), who + " hands")
			cuts[b.points] = true
		ok(cuts.size() == 6, who + " has six different faces")
	for what in Items.ALL:
		var b := Block.new(1)
		Items.draw(b, what)
		_flat(b, what)


func _screen() -> void:
	var table: Node2D = load("res://scenes/table.tscn").instantiate()
	root.add_child(table)
	table.set_process(false)
	ok(is_equal_approx(table.STEP, 0.125), "eight steps a second")
	ok(table.LOOT.keys().size() == 10, "ten items out")
	ok(table.CRATES.size() == 4, "four crates")
	for b: Block in table._still + table._front:
		_flat(b, "room")
	for who: String in table.SEATS:
		ok(table.star_at(table.SEATS[who] + Vector2(0, -260)) == who, "a click lands on " + who)
		var faces := {}
		var heard := {}
		for i in 24:
			table.poke(who)
			faces[table.mood[who]] = true
			heard[table.line] = true
			_flat(table._slip, "slip")
			var box := Rect2(table._slip.points[0], Vector2.ZERO)
			for p in table._slip.points:
				box = box.expand(p)
			ok(Rect2(30, 26, 1860, 530).encloses(box), "slip stays on the wall: " + table.line)
		ok(faces.size() == 6, who + " goes through all six faces")
		ok(heard.size() == 20, "%s gets through all twenty lines (%d)" % [who, heard.size()])
	ok(table.star_at(Vector2(1700, 200)) == "", "a click on the wall does nothing")
	# a real mouse button through the real viewport
	var was: int = table.mood.nan
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	click.position = table.SEATS.nan + Vector2(0, -200)
	root.push_input(click, true)
	ok(table.mood.nan == (was + 1) % 6 and table.line in Words.lines("nan", Face.MOODS[table.mood.nan]), "a mouse click changes Nan's face and gets a line")
	# recutting a face has to fit inside one step
	table._cuts.clear()
	var t := Time.get_ticks_msec()
	for who: String in table.SEATS:
		table._cut(who, 1, 0, false)
	t = (Time.get_ticks_msec() - t) / 3
	ok(t < 125, "a new face takes %d ms to cut" % t)
	print("a new face takes %d ms to cut" % t)
