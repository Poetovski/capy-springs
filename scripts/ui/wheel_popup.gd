extends RefCounted
## Окно «Колесо удачи»: бесплатный прокрут раз в час (копится до трёх).
## Сектор выбирает Game.wheel_roll(), награду выдаёт Game.wheel_apply(),
## когда колесо на экране остановится (или окно закроют раньше).

const D = preload("res://scripts/data.gd")
const K = preload("res://scripts/ui/ui_kit.gd")

const SPIN_TIME: float = 4.2
const TURNS: int = 6

var popups: Control
var stage: Control
var toast: Callable

var face: Control
var spin_btn: Button
var status_label: Label
var result_label: Label
var spinning: bool = false


func _init(popups_node: Control, stage_node: Control, toast_cb: Callable) -> void:
	popups = popups_node
	stage = stage_node
	toast = toast_cb


func show_wheel() -> void:
	spinning = false
	var vb: VBoxContainer = popups.open_panel(popups.is_open())
	var w: float = minf(500.0, popups.size.x - 120.0)
	vb.custom_minimum_size = Vector2(w + 40.0, 0)
	vb.add_child(K.label(Game.txt("wheel_title"), 32, K.C_BROWN, true))

	var holder: Control = Control.new()
	holder.custom_minimum_size = Vector2(w, w + 18.0)
	vb.add_child(holder)
	face = WheelFace.new()
	face.size = Vector2(w, w)
	face.position = Vector2(0, 18)
	face.pivot_offset = face.size * 0.5
	face.audio = popups.audio
	holder.add_child(face)
	var ptr: Pointer = Pointer.new()
	ptr.size = Vector2(44, 52)
	ptr.position = Vector2(w * 0.5 - 22.0, 0)
	holder.add_child(ptr)
	face.tree_exiting.connect(_on_closed)

	result_label = K.label("", 24, K.C_MANDARIN, true, true)
	result_label.custom_minimum_size = Vector2(w, 0)
	vb.add_child(result_label)
	status_label = K.label("", 19, K.C_BROWN_SOFT, true, true)
	status_label.custom_minimum_size = Vector2(w, 0)
	vb.add_child(status_label)
	spin_btn = K.button(Game.txt("wheel_spin"), K.C_ORANGE, 28, Vector2(0, 72), _on_spin)
	vb.add_child(spin_btn)
	var hint: Label = K.label(Game.txt("wheel_hint"), 16, K.C_BROWN_SOFT, true, true)
	hint.custom_minimum_size = Vector2(w, 0)
	vb.add_child(hint)
	vb.add_child(K.button(Game.txt("close"), K.C_GREEN, 22, Vector2(0, 56), popups.close))

	var t: Timer = Timer.new()
	t.wait_time = 0.5
	t.autostart = true
	t.timeout.connect(_refresh)
	vb.add_child(t)
	_refresh()


func _refresh() -> void:
	if not is_instance_valid(status_label):
		return
	var s: String = Game.txt("wheel_charges") % [Game.wheel_charges, D.WHEEL_MAX]
	var left: int = Game.wheel_seconds_left()
	if Game.wheel_charges >= D.WHEEL_MAX:
		s += "\n" + Game.txt("wheel_full")
	elif left > 0:
		s += "\n" + Game.txt("wheel_next") % clock(left)
	status_label.text = s
	spin_btn.disabled = spinning or Game.wheel_charges <= 0
	spin_btn.modulate.a = 0.5 if spin_btn.disabled else 1.0


static func clock(sec: int) -> String:
	if sec >= 3600:
		return "%d:%02d:%02d" % [sec / 3600, (sec / 60) % 60, sec % 60]
	return "%d:%02d" % [sec / 60, sec % 60]


func _on_spin() -> void:
	if spinning:
		return
	var idx: int = Game.wheel_roll()
	if idx < 0:
		return
	spinning = true
	result_label.text = ""
	_refresh()
	var n: int = D.WHEEL.size()
	var sector: float = TAU / float(n)
	# Сектор i занимает углы [i*sector, (i+1)*sector] от верха по часовой.
	# Чтобы его середина встала под стрелку, колесо поворачиваем на -(середина).
	var jitter: float = randf_range(-0.36, 0.36) * sector
	var base: float = fposmod(face.rotation, TAU)
	var target: float = face.rotation - base + TAU * TURNS + fposmod(-(idx + 0.5) * sector + jitter, TAU)
	var tw: Tween = face.create_tween()
	tw.tween_property(face, "rotation", target, SPIN_TIME).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	tw.finished.connect(_on_stopped)


func _on_stopped() -> void:
	spinning = false
	face.queue_redraw()
	var id: String = ""
	if Game.wheel_pending >= 0:
		id = str(D.WHEEL[Game.wheel_pending]["id"])
	var t: String = Game.wheel_apply()
	if t == "":
		return
	result_label.text = t
	result_label.pivot_offset = result_label.size * 0.5
	result_label.scale = Vector2(0.6, 0.6)
	result_label.create_tween().tween_property(result_label, "scale", Vector2.ONE, 0.35).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	if popups.audio:
		popups.audio.gold(1.2 if id == "jackpot" else 1.0)
	if id == "jackpot" or id == "mandarins" or id == "boost60":
		stage.celebrate(true)
	_refresh()


## Окно закрыли, пока колесо крутилось: награда не пропадает.
func _on_closed() -> void:
	if Game.wheel_pending >= 0:
		var t: String = Game.wheel_apply()
		if t != "" and toast.is_valid():
			toast.call(t)
	spinning = false


class WheelFace extends Control:
	var audio: Node
	var _last_tick: int = 0

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _process(_d: float) -> void:
		# Щелчок на каждой границе сектора, как у настоящего колеса
		var k: int = int(floor(rotation / (TAU / float(D.WHEEL.size()))))
		if k != _last_tick:
			_last_tick = k
			queue_redraw()   # подписи переворачиваются по мере вращения
			if audio:
				audio.pop()

	func _draw() -> void:
		var c: Vector2 = size * 0.5
		var r: float = minf(size.x, size.y) * 0.5 - 6.0
		var n: int = D.WHEEL.size()
		var sector: float = TAU / float(n)
		draw_circle(c, r + 6.0, K.C_BROWN)
		for i in n:
			var a0: float = -PI * 0.5 + i * sector
			var pts: PackedVector2Array = [c]
			for s in 17:
				pts.append(c + Vector2.from_angle(a0 + sector * s / 16.0) * r)
			var col: Color = D.WHEEL[i]["color"]
			if i % 2 == 1:
				col = col.lightened(0.18)
			draw_colored_polygon(pts, col)
			draw_line(c, c + Vector2.from_angle(a0) * r, Color(K.C_BROWN, 0.55), 3.0, true)
		var font: Font = get_theme_default_font()
		var fs: int = int(clampf(r * 0.085, 15.0, 24.0))
		for i in n:
			var mid: float = -PI * 0.5 + (i + 0.5) * sector
			# Подписи на левой половине переворачиваем, чтобы не читать вверх ногами
			var flip: bool = cos(mid + rotation) < -0.01
			draw_set_transform(c, mid + (PI if flip else 0.0), Vector2.ONE)
			var txt: String = str(D.WHEEL[i][Game.lang])
			var tw: float = r * 0.66
			var at: Vector2 = Vector2(-r * 0.94 if flip else r * 0.28, fs * 0.36)
			draw_string_outline(font, at, txt, HORIZONTAL_ALIGNMENT_CENTER, tw, fs, 5, Color(1, 1, 1, 0.85))
			draw_string(font, at, txt, HORIZONTAL_ALIGNMENT_CENTER, tw, fs, K.C_BROWN)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		draw_circle(c, r * 0.2, K.C_BROWN)
		draw_circle(c, r * 0.2 - 5.0, Color("ffe9b8"))
		var m: Texture2D = K.tex("mandarin")
		if m:
			var ms: float = r * 0.26
			draw_texture_rect(m, Rect2(c - Vector2(ms, ms) * 0.5, Vector2(ms, ms)), false)


class Pointer extends Control:
	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void:
		var pts: PackedVector2Array = [Vector2(0, 0), Vector2(size.x, 0), Vector2(size.x * 0.5, size.y)]
		draw_colored_polygon(pts, Color("e2574c"))
		draw_polyline(PackedVector2Array([pts[0], pts[1], pts[2], pts[0]]), K.C_BROWN, 4.0, true)
