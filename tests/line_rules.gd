class_name LineRules
## Says what is wrong with a line of player text. Empty means nothing found.

const MAX_WORDS := 10

const BANNED: Array[String] = [
	# dashes and pirate talk
	"\u2014", "\u2013", " - ", "--", "...", "\u2026", ";", "arr", "arrr", "matey", "ahoy", "avast", "yo ho", "shiver",
	"landlubber", "scallywag", "booty", "davy jones", "me hearties", "savvy", "aye",
	# sayings and speeches
	"comes due", "come due", "every debt", "loyalty", "honor", "honour", "destiny", "fate", "fortune favors",
	"in the end", "at the end of the day", "remember this", "mark my words", "make no mistake", "nothing is free",
	"blood is", "the sea takes", "the sea gives", "gold fades", "endures", "trust is", "a wise", "they say",
	"let that be", "lesson", "price to pay", "worth its weight", "always a", "powerful enemy", "you'll regret",
	"some things", "some debts", "there's a difference", "that's the thing about", "funny thing",
	# words that turn up when a machine is trying to be atmospheric
	"whisper", "echo", "shadow", "tapestry", "dance", "testament", "delve", "embrace", "forged", "unspoken",
	"legend", "treasure", "adventure", "journey",
]


static func words(line: String) -> int:
	return line.split(" ", false).size()


static func faults(line: String) -> Array[String]:
	var out: Array[String] = []
	if words(line) > MAX_WORDS:
		out.append("%d words" % words(line))
	var low := line.to_lower()
	for b in BANNED:
		var hit := low.contains(b)
		if hit and b[0] >= "a" and b[0] <= "z":
			hit = _match("\\b" + b.replace(".", "\\.") + "\\b", low)
		if hit:
			out.append("banned: " + b)
	if _match("[\\w' ]+, [\\w' ]+,? (and|or) [\\w']+", low) or _match("^(\\w+[.,!?] ){2,}\\w+[.!?]?$", low):
		out.append("list of three")
	if _match("\\b(not|isn't|wasn't|aren't|don't|never)\\b[^.?!]*[,.;] ?(but|it's|it is|it was|just|only)\\b", low) \
			or _match("\\bnot (just|only|merely)\\b", low) or _match(", not \\w+", low):
		out.append("not X but Y")
	if _match("^(every|all|no one|nobody|a man|men|gold|coin|greed|death) (who|that|is|are|has|never|always|must)\\b", low):
		out.append("saying")
	return out


static func _match(pattern: String, text: String) -> bool:
	return RegEx.create_from_string(pattern).search(text) != null
