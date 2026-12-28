extends SceneTree
## Renders review pictures. Run under a display:
##   godot --path . -s tools/shoot.gd -- moods ebbe out.png

const Sheet := preload("res://tools/sheet.gd")
const Guide := preload("res://tools/guide.gd")


func _init() -> void:
	_go.call_deferred()


func _go() -> void:
	var a := OS.get_cmdline_user_args()
	var view := SubViewport.new()
	var sheet: Node2D
	if a[0] == "screen":
		# the real scene; extra words are stars to click, in order
		sheet = load("res://scenes/table.tscn").instantiate()
		view.size = Vector2i(1920, 1080)
	elif a[0] == "guide":
		sheet = Guide.new()
		view.size = sheet.sheet_size()
	else:
		sheet = Sheet.new()
		sheet.kind = a[0]
		sheet.args = a.slice(1, a.size() - 1)
		view.size = sheet.sheet_size()
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	view.transparent_bg = false
	root.add_child(view)
	view.add_child(sheet)
	if a[0] == "screen":
		sheet.set_process(false)
		for who in a.slice(1, a.size() - 1):
			sheet.poke(who)
		for i in 3:
			sheet.tick()
	for i in 4:
		await process_frame
	await RenderingServer.frame_post_draw
	var err := view.get_texture().get_image().save_png(a[a.size() - 1])
	quit(err)
