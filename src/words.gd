class_name Words
## Reads text/text.json, which holds everything the player can read.

const FILE := "res://text/text.json"

static var _all: Dictionary


static func all() -> Dictionary:
	if _all.is_empty():
		_all = JSON.parse_string(FileAccess.get_file_as_string(FILE))
	return _all


static func lines(who: String, mood: String) -> Array[String]:
	var out: Array[String] = []
	for l: Dictionary in all().stars[who].lines:
		if l.face == mood:
			out.append(l.say)
	return out
