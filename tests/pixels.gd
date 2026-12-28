extends SceneTree
## Needs a display: godot --path . -s tests/pixels.gd
## Counts the colors that really reach the screen, and compares silhouettes.

const Sheet := preload("res://tools/sheet.gd")
const Guide := preload("res://tools/guide.gd")

var bad := 0


func _init() -> void:
	_go.call_deferred()


func ok(fine: bool, what: String) -> void:
	print("ok    " if fine else "FAIL  ", what)
	if not fine:
		bad += 1


func _print_off(node: Node, size: Vector2i) -> Image:
	var view := SubViewport.new()
	view.size = size
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(view)
	view.add_child(node)
	for i in 3:
		await process_frame
	await RenderingServer.frame_post_draw
	var img := view.get_texture().get_image()
	img.convert(Image.FORMAT_RGB8)
	view.queue_free()
	return img


func _strays(img: Image) -> int:
	var allowed := {}
	for c in Palette.ALL:
		allowed[(c.r8 << 16) | (c.g8 << 8) | c.b8] = true
	var raw := img.get_data()
	var n := 0
	for i in range(0, raw.size(), 3):
		if not allowed.has((raw[i] << 16) | (raw[i + 1] << 8) | raw[i + 2]):
			n += 1
	return n


func _go() -> void:
	var table: Node2D = load("res://scenes/table.tscn").instantiate()
	table.ready.connect(func() -> void:
		table.set_process(false)
		table.poke("nan"))
	ok(_strays(await _print_off(table, Vector2i(1920, 1080))) == 0, "screen has only the four colors")
	var sheet := Sheet.new()
	sheet.kind = "faces"
	ok(_strays(await _print_off(sheet, sheet.sheet_size())) == 0, "eighteen faces have only the four colors")
	var guide := Guide.new()
	ok(_strays(await _print_off(guide, guide.sheet_size())) == 0, "style guide has only the four colors")
	var black: Array[Image] = []
	for who in Stars.ORDER:
		var one := Sheet.new()
		one.kind = "one_black"
		one.args = PackedStringArray([who])
		var img: Image = await _print_off(one, Vector2i(700, 700))
		img.resize(100, 100, Image.INTERPOLATE_NEAREST)
		black.append(img)
	for i in 3:
		for j in range(i + 1, 3):
			var both := 0
			var either := 0
			for y in 100:
				for x in 100:
					var a := black[i].get_pixel(x, y).v < 0.3
					var b := black[j].get_pixel(x, y).v < 0.3
					both += int(a and b)
					either += int(a or b)
			var same := float(both) / either
			ok(same < 0.8, "%s and %s overlap %d%% in silhouette" % [Stars.ORDER[i], Stars.ORDER[j], same * 100])
	quit(1 if bad else 0)
