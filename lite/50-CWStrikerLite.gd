# name: CW Striker Lite
# desc: Striker-style gamepad for Chakra Warriors: radial jutsu/tool/mode wheels and a full Xbox layout, no game files touched.
extends Node

## ===========================================================================
## CW STRIKER LITE — versión en formato Mod Manager del fork «CW-Striker».
##
## El gestor de mods ejecuta este script DENTRO del juego original, sin
## tocar su código compilado. Por eso la Lite solo puede hacer lo que se
## puede hacer desde fuera:
##   * Observar el mando cada frame (polling propio en _process).
##   * Mandar al juego SUS PROPIAS acciones (InputEventAction sintéticos y
##     Input.action_press), igual que si fueran teclas: salto, ataque,
##     guardia, salto de chakra, Lay Low, cargar chakra, poción, píldora…
##   * Llamar a las funciones públicas del juego: PlayerCombat.begin_cast()
##     para lanzar jutsus, la API Modes (modes.gd) para los modos, y
##     Hud.close_dialog() para cerrar diálogos con B.
##   * Dibujar su propia interfaz (las ruedas) en una capa propia.
## Lo que exige reescribir player.gd / player_combat.gd por dentro (pase de
## agilidad, cancelaciones, juggle, wire kunai, deflect, esquiva de guardia,
## golpe fuerte con rama «up», carrera ninja sostenida…) NO puede ir aquí:
## eso es la versión completa. Ver el README del repositorio.
##
## Esquema (mando Xbox), igual que la versión completa:
##   LB toque/rueda 1 · RB toque/rueda 2 · LB+RB toque/rueda 3 (mantener =
##   rueda) · B toque = herramienta, mantener = rueda de herramientas ·
##   cruceta ↑ toque = modo, mantener = rueda de modos · cruceta ↓ toque =
##   Lay Low, mantener = cargar chakra · cruceta ←/→ = poción / píldora ·
##   A saltar · X ataque · LT guardia (en hitstun/derribado: sustitución) ·
##   RT salto de chakra · clic stick der. = fijar objetivo · clic stick
##   izq. = dash (aéreo / de pared / hacia el objetivo fijado) · botón de
##   las tres rayitas = menú ninja · View mantenido = capa CW (cruceta ↓
##   interactuar, ← desenvainar, → dōjutsu, clic stick izq. posturas,
##   tres rayitas mapa) con su barrita de ayudas en pantalla.
##   Stick izquierdo = moverse · stick derecho = cámara.
## Y (golpe fuerte) no tiene función en la Lite: la rama fuerte solo existe
## dentro del código de la versión completa.
## ===========================================================================

const HOLD_MS := 220          # mantener: abre la rueda / pasa a cargar chakra
const CHORD_MS := 120         # ventana para que LB+RB cuente como acorde
const SAVE_PATH := "user://striker_wheels.json"   # el mismo archivo que la versión completa
const CAM_RATE := 180.0       # grados/seg del stick derecho a inclinación plena (sens = 1)
const TRIG_ON := 0.35         # umbral de gatillo para «pulsado»
const TRIG_OFF := 0.25        # umbral para «soltado» (histéresis)
const MOVE_DEAD := 0.15       # zona muerta de las acciones de movimiento

const TOOL_ICONS := {"agiz_kozu": "flame", "aobiko": "bomb", "inochi_kare": "potion", "genjutsu_kosui": "leaf", "genjutsu_yaku": "pill", "bijugan": "pill", "mushu_dokugiri": "bomb", "kosho_mimikazari": "flame", "hiko_tsubasa": "star", "yuki_ita": "arrow", "okarina": "leaf", "eiyu_mizu": "potion", "toge_dama": "bomb", "kemuri_fuda": "seal", "chusha_bari": "arrow", "kemuri_senkodan": "eye", "kunai": "kunai", "shuriken": "shuriken", "tag": "seal", "smoke": "bomb", "senbon": "arrow", "makibishi": "star", "hikaridama": "eye", "togarashi_dama": "flame", "kibaku_dama": "bomb", "hyodama": "bomb", "raizutsu": "bomb", "suzu": "star", "boenkyo": "eye", "bakusaidama": "bomb", "kibaku_fuda": "seal", "doku": "flame", "gedokuyaku": "pill", "kosen": "arrow", "sode_kunai": "kunai", "nuno_maki": "seal", "fuin_fuda": "seal", "kekkai_fuda": "seal"}
const MODE_COLORS := {"cloak": Color(0.85, 0.55, 0.25), "kurama_link": Color(1.0, 0.78, 0.3), "biju": Color(0.8, 0.35, 0.2),
	"biju_chakra": Color(0.95, 0.6, 0.2), "biju_link": Color(1.0, 0.7, 0.25), "biju_baryon": Color(0.9, 0.25, 0.25),
	"gates": Color(0.55, 0.85, 0.4), "sage": Color(0.4, 0.75, 0.55), "sennin_modo": Color(0.4, 0.75, 0.55),
	"rikudo_sennin_modo": Color(0.95, 0.9, 0.6), "rikudo_senjutsu": Color(0.9, 0.85, 0.55)}


# ---------------------------------------------------------------------------
# La rueda radial (clase interna): la misma de la versión completa,
# reescrita para vivir fuera del juego — se dibuja en una CanvasLayer
# propia del mod y habla con los autoloads por su ruta (/root/...).
# items: Array de Dictionary {id, name, short, color, loaded, icon}
# ---------------------------------------------------------------------------
class Wheel extends Control:
	const WHEEL_TS := 0.25      # cámara lenta con la rueda abierta
	const DEAD := 0.45          # zona muerta central del stick derecho
	const RADIUS := 148.0
	const INNER := 50.0         # radio del disco central
	const OPEN_MS := 100        # pop-in de apertura (reloj real, no escalado)

	static var is_open := false
	static var _inst = null
	static var _lzfx = null

	var sel := -1               # rebanada marcada (-1 = ninguna)
	var _items: Array = []
	var _title := ""
	var _hint := ""
	var _open_ms := 0
	var _prev_ts := 1.0         # base_time_scale previo: se restaura al cerrar

	static func open_wheel(items: Array, title: String, hint := "") -> void:
		if _inst != null:
			_inst._open(items, title, hint)

	static func close_wheel() -> void:
		if _inst != null and is_open:
			_inst._close()

	static func selected_index() -> int:
		return _inst.sel if _inst != null and is_open else -1

	static func _ui():
		if _lzfx == null:
			_lzfx = load("res://scripts/core/lazy_fx.gd")
		return _lzfx.g("UI")

	func _game() -> Node:
		return get_tree().root.get_node_or_null("Game")

	func _combat() -> Node:
		return get_tree().root.get_node_or_null("Combat")

	func _ready() -> void:
		_inst = self
		process_mode = Node.PROCESS_MODE_ALWAYS
		set_anchors_preset(Control.PRESET_FULL_RECT)
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		visible = false

	func _open(items: Array, title: String, hint: String) -> void:
		_items = items
		_title = title
		_hint = hint
		sel = -1
		_open_ms = Time.get_ticks_msec()
		var cb = _combat()
		if cb != null:
			_prev_ts = float(cb.get("base_time_scale"))
			cb.set("base_time_scale", WHEEL_TS)
		is_open = true
		visible = true
		queue_redraw()

	func _close() -> void:
		is_open = false
		visible = false
		var cb = _combat()
		if cb != null:
			cb.set("base_time_scale", _prev_ts)

	func _process(_dt: float) -> void:
		if not is_open:
			return
		# Red de seguridad: la rueda no sobrevive a una pausa ni a un panel.
		var g = _game()
		if g == null or bool(g.get("paused")) or bool(g.get("ui_open")):
			_close()
			return
		# Selección por el ángulo del stick derecho. Selección con memoria
		# (v0.6.4): solo se actualiza la marca con el stick FUERA del centro;
		# en el centro la marca se queda donde estaba.
		var pads := Input.get_connected_joypads()
		if pads.is_empty():
			return
		var dev := int(pads[0])
		var v := Vector2(Input.get_joy_axis(dev, JOY_AXIS_RIGHT_X), Input.get_joy_axis(dev, JOY_AXIS_RIGHT_Y))
		var n := _items.size()
		if n > 0 and v.length() >= DEAD:
			var step := TAU / float(n)
			var rel := fposmod(v.angle() + PI * 0.5, TAU)   # 0 = arriba, horario
			sel = int(rel / step + 0.5) % n
		queue_redraw()

	## Factor de apertura 0..1 con easing; con el reloj real, porque con la
	## cámara lenta el dt llega escalado y el pop-in se vería lento.
	func _open_k() -> float:
		var k := clampf(float(Time.get_ticks_msec() - _open_ms) / float(OPEN_MS), 0.0, 1.0)
		return k * k * (3.0 - 2.0 * k)

	func _txt(p: Vector2, text: String, fsize: int, col: Color, bold := false, w := 150.0) -> void:
		var f: Font = _ui().font(bold)
		var pos := Vector2(p.x - w * 0.5, p.y + fsize * 0.35)
		draw_string_outline(f, pos, text, HORIZONTAL_ALIGNMENT_CENTER, w, fsize, 5, Color(0, 0, 0, 0.85 * col.a))
		draw_string(f, pos, text, HORIZONTAL_ALIGNMENT_CENTER, w, fsize, col)

	func _draw() -> void:
		if not is_open or _items.is_empty():
			return
		var ui = _ui()
		var c := get_viewport_rect().size * 0.5
		var k := _open_k()
		var r_out := RADIUS * (0.72 + 0.28 * k)
		var n := _items.size()
		var step := TAU / float(n)
		draw_circle(c, r_out + 30.0, Color(0.01, 0.01, 0.02, 0.55 * k))
		draw_arc(c, r_out + 2.0, 0.0, TAU, 72, Color(1.0, 0.95, 0.88, 0.35 * k), 2.0, true)
		for i in n:
			var it: Dictionary = _items[i]
			var mid := -PI * 0.5 + step * float(i)   # la rebanada 0 mira arriba
			var gap := 0.03
			var rr := r_out * (1.07 if i == sel else 1.0)
			var pts := PackedVector2Array()
			pts.append(c)
			var seg := 10
			for s in seg + 1:
				var a := mid - step * 0.5 + gap + (step - gap * 2.0) * float(s) / float(seg)
				pts.append(c + Vector2(cos(a), sin(a)) * rr)
			var col: Color = it.get("color", Color(0.85, 0.78, 0.6))
			draw_colored_polygon(pts, Color(col, (0.92 if i == sel else 0.5) * k))
			if i == sel:
				draw_arc(c, rr, mid - step * 0.5 + gap, mid + step * 0.5 - gap, 16, Color(1, 1, 1, 0.85 * k), 2.5, true)
			if bool(it.get("loaded", false)):
				draw_circle(c + Vector2(cos(mid), sin(mid)) * r_out * 0.88, 5.0, Color(ui.GOLD, k))
			var lp := c + Vector2(cos(mid), sin(mid)) * (INNER + r_out) * 0.56
			var tex = it.get("icon", null) as Texture2D
			if tex != null:
				var isz := 44.0 if i == sel else 36.0
				var ir := Rect2(lp - Vector2(isz, isz) * 0.5 - Vector2(0, 10), Vector2(isz, isz))
				draw_texture_rect(tex, Rect2(ir.position + Vector2(1.5, 2.5), ir.size), false, Color(0, 0, 0, 0.5 * k))
				draw_texture_rect(tex, ir, false, Color(1, 1, 1, (0.98 if i == sel else 0.88) * k))
			var short := String(it.get("short", ""))
			if short != "":
				_txt(lp + Vector2(0, 24), short, 13 if i == sel else 12, Color(1, 1, 1, k) if i == sel else Color(0.92, 0.93, 0.95, 0.9 * k), i == sel, 130.0)
		draw_circle(c, INNER, Color(0.03, 0.03, 0.04, 0.94 * k))
		draw_arc(c, INNER, 0.0, TAU, 48, Color(1.0, 0.95, 0.88, 0.4 * k), 1.5, true)
		if sel >= 0 and sel < n:
			_txt(c, String(_items[sel].get("name", "")), 15, Color(ui.TEXT, k), true, 300.0)
		else:
			_txt(c, _title, 14, Color(ui.MUTED, k), true, 300.0)
		if _hint != "":
			_txt(Vector2(c.x, c.y + r_out + 32.0), _hint, 12, Color(ui.MUTED, 0.85 * k), false, 360.0)


# ---------------------------------------------------------------------------
# Estado del mod
# ---------------------------------------------------------------------------
var _game: Node = null        # /root/Game
var _hud: Node = null         # /root/Hud
var _data: Node = null        # /root/Data
var _lzfx = null              # lazy_fx.gd (para pedir las clases del juego)
var _builds = null            # builds.gd
var _pcombat = null           # player_combat.gd (estáticos de herramientas)
var _modes = null             # modes.gd (API Modes)
var _beasts = null            # tailed_beasts.gd
var _susanoo = null           # susanoo.gd
var _mwork = null             # mission_work.gd

var _canvas: CanvasLayer = null
var _wheel: Wheel = null
var _layer_bar: PanelContainer = null

var _held := {}               # acción -> true: acciones que ESTE mod tiene pulsadas
var _move_last := {}          # acción de movimiento -> última fuerza aplicada
var _dead_orig := {}          # acción de movimiento -> zona muerta original
var _ui_added := []           # [acción, evento] añadidos a ui_* (para quitarlos)
var _ui_ok := false
var _ui_next_ms := 0

# máquina de gestos (la misma lógica que la versión completa, en player.gd)
var _pw_lb_ms := 0
var _pw_rb_ms := 0
var _pw_b_ms := 0
var _pw_down_ms := 0
var _pw_up_ms := 0
var _pw_lb_prev := false
var _pw_rb_prev := false
var _pw_b_prev := false
var _pw_dn_prev := false
var _pw_up_prev := false
var _pw_chord := false
var _pw_down_charge := false
var _pw_wheel := 0            # 0 ninguna · 1-3 jutsus · 4 herramientas · 5 modos
var _pw_wheel_items := {}
var _pw_loaded := {}
var _pw_loaded_ok := false

# botones base / gatillos / capa: flancos del frame anterior
var _btn_prev := {}
var _lt_on := false
var _lt_sub := false          # este LT salió como sustitución, no como guardia
var _rt_on := false
var _layer_prev := false
var _int_prev := false        # flanco de interactuar (capa)
var _doj_prev := false        # flanco de dōjutsu (capa)

# diálogos
var _dlg_was := false
var _dlg_b_prev := false
var _dlg_focus_ms := 0


func enable() -> bool:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_canvas = CanvasLayer.new()
	_canvas.layer = 8
	add_child(_canvas)
	_wheel = Wheel.new()
	_canvas.add_child(_wheel)
	_build_layer_bar()
	_ensure_ui_actions()
	return true


func disable() -> void:
	_reset_all()
	_release_movement()
	_restore_dead()
	_remove_ui_actions()
	if _canvas != null:
		_canvas.queue_free()
		_canvas = null
		_wheel = null
		_layer_bar = null


# ---------------------------------------------------------------------------
# Resolución perezosa de nodos y scripts del juego (en enable() los
# autoloads pueden no existir aún; se reintenta cada frame hasta tenerlos)
# ---------------------------------------------------------------------------
func _resolve() -> void:
	if _game == null:
		_game = get_node_or_null("/root/Game")
	if _hud == null:
		_hud = get_node_or_null("/root/Hud")
	if _data == null:
		_data = get_node_or_null("/root/Data")
	if _lzfx == null:
		_lzfx = load("res://scripts/core/lazy_fx.gd")
	if _builds == null:
		_builds = load("res://scripts/core/builds.gd")
	if _pcombat == null:
		_pcombat = load("res://scripts/combat/player_combat.gd")
	if _modes == null:
		_modes = load("res://scripts/combat/modes.gd")
	if _beasts == null:
		_beasts = load("res://scripts/core/tailed_beasts.gd")
	if _susanoo == null:
		_susanoo = load("res://scripts/combat/susanoo.gd")
	if _mwork == null:
		_mwork = load("res://scripts/core/mission_work.gd")


func _lz(n: String):
	return _lzfx.g(n)


func _player():
	if _game == null:
		return null
	var p = _game.get("player")
	return p if is_instance_valid(p) else null


func _loaded() -> bool:
	var p = _player()
	if p == null or _game == null:
		return false
	if _data == null or _lzfx == null or _builds == null or _pcombat == null \
			or _modes == null or _beasts == null or _susanoo == null or _mwork == null:
		return false
	var pr = _game.get("profile")
	return pr is Dictionary and not (pr as Dictionary).is_empty()


func _device() -> int:
	var pads := Input.get_connected_joypads()
	return int(pads[0]) if not pads.is_empty() else -1


func _btn(dev: int, b: int) -> bool:
	return dev >= 0 and Input.is_joy_button_pressed(dev, b)


# ---------------------------------------------------------------------------
# Síntesis de acciones: el juego recibe las acciones como si fueran sus
# teclas. _press/_release mantienen a la vez el ESTADO (lo que lee el
# polling: guardia, carga de chakra…) y el EVENTO (lo que leen los
# _unhandled_input: salto, ataque, Lay Low, sustitución…), el mismo doble
# camino que la versión completa usa para «charge».
# ---------------------------------------------------------------------------
func _ev(action: String, pressed: bool) -> void:
	if not InputMap.has_action(action):
		return
	var e := InputEventAction.new()
	e.action = action
	e.pressed = pressed
	Input.parse_input_event(e)


func _press(action: String) -> void:
	if bool(_held.get(action, false)) or not InputMap.has_action(action):
		return
	_held[action] = true
	Input.action_press(action)
	_ev(action, true)


func _release(action: String) -> void:
	if not bool(_held.get(action, false)):
		return
	_held.erase(action)
	Input.action_release(action)
	_ev(action, false)


func _tap(action: String) -> void:
	_ev(action, true)
	_ev(action, false)


func _release_all_held() -> void:
	for a in _held.keys():
		Input.action_release(String(a))
		_ev(String(a), false)
	_held.clear()
	_lt_on = false
	_lt_sub = false
	_rt_on = false


# ---------------------------------------------------------------------------
# Bucle principal del mod
# ---------------------------------------------------------------------------
func _process(dt: float) -> void:
	_resolve()
	if not _ui_ok and Time.get_ticks_msec() >= _ui_next_ms:
		_ensure_ui_actions()
	if _game == null or _hud == null:
		return
	var dev := _device()
	# --- diálogos: B cierra de verdad y la primera opción recibe el foco ---
	var dlg := _hud.has_method("dialog_open") and bool(_hud.dialog_open())
	if dlg:
		_dialog_branch(dev)
	else:
		_dlg_was = false
		_dlg_b_prev = _btn(dev, JOY_BUTTON_B)
	# --- fuera de partida / pausa / panel abierto: todo suelto y en silencio
	if not _loaded() or bool(_game.get("paused")) or bool(_game.get("ui_open")):
		if _any_active():
			_reset_all()
		_release_movement()
		_sync_prevs(dev)
		if _layer_bar != null:
			_layer_bar.visible = false
		_layer_prev = _btn(dev, JOY_BUTTON_BACK)
		return
	if dev < 0:
		if _any_active():
			_reset_all()
		_release_movement()
		return
	# --- en partida ---
	var layer := _btn(dev, JOY_BUTTON_BACK)
	if layer and not _layer_prev:
		_gestures_reset()          # entrar en la capa cancela cualquier gesto
	if not layer and _layer_prev:
		_layer_release()           # soltar View suelta lo que la capa mantenía
	if layer:
		_layer_tick(dev)
		_sync_gesture_prevs(dev)
	else:
		_gestures_tick(dev)
	_base_buttons(dev, layer)
	_triggers(dev)
	_movement(dev)
	_camera(dev, dt)
	if _layer_bar != null:
		_layer_bar.visible = layer
	_layer_prev = layer


func _any_active() -> bool:
	return _pw_wheel > 0 or _pw_lb_ms > 0 or _pw_rb_ms > 0 or _pw_b_ms > 0 \
		or _pw_down_ms > 0 or _pw_up_ms > 0 or _pw_down_charge or not _held.is_empty()


func _reset_all() -> void:
	_gestures_reset()
	_release_all_held()


## Con la interfaz abierta o sin partida, los flancos se sincronizan con el
## estado físico para que al volver no salten gestos fantasma.
func _sync_prevs(dev: int) -> void:
	_sync_gesture_prevs(dev)
	_dlg_b_prev = _btn(dev, JOY_BUTTON_B)
	for b in [JOY_BUTTON_A, JOY_BUTTON_X, JOY_BUTTON_DPAD_LEFT, JOY_BUTTON_DPAD_RIGHT, JOY_BUTTON_LEFT_STICK, JOY_BUTTON_RIGHT_STICK, JOY_BUTTON_START]:
		_btn_prev[b] = _btn(dev, b)
	_lt_on = Input.get_joy_axis(dev, JOY_AXIS_TRIGGER_LEFT) >= TRIG_ON if dev >= 0 else false
	_rt_on = Input.get_joy_axis(dev, JOY_AXIS_TRIGGER_RIGHT) >= TRIG_ON if dev >= 0 else false
	_int_prev = _btn(dev, JOY_BUTTON_DPAD_DOWN)
	_doj_prev = _btn(dev, JOY_BUTTON_DPAD_RIGHT)


func _sync_gesture_prevs(dev: int) -> void:
	_pw_lb_prev = _btn(dev, JOY_BUTTON_LEFT_SHOULDER)
	_pw_rb_prev = _btn(dev, JOY_BUTTON_RIGHT_SHOULDER)
	_pw_b_prev = _btn(dev, JOY_BUTTON_B)
	_pw_dn_prev = _btn(dev, JOY_BUTTON_DPAD_DOWN)
	_pw_up_prev = _btn(dev, JOY_BUTTON_DPAD_UP)


# ---------------------------------------------------------------------------
# Botones base: A saltar · X ataque · clic der. fijar objetivo (con la
# semántica «mantenido» de una tecla real). Con la capa puesta cambian el
# clic izq. (posturas), Start (mapa) y la cruceta ←/→ (desenvainar/dōjutsu
# van en _layer_tick; aquí solo se apagan poción/píldora).
# ---------------------------------------------------------------------------
func _base_buttons(dev: int, layer: bool) -> void:
	_held_btn(dev, JOY_BUTTON_A, "jump")
	_held_btn(dev, JOY_BUTTON_X, "attack")
	_held_btn(dev, JOY_BUTTON_RIGHT_STICK, "lock")
	if layer:
		_tap_btn(dev, JOY_BUTTON_LEFT_STICK, "wstance")
		_tap_btn(dev, JOY_BUTTON_START, "map")
		_tap_btn(dev, JOY_BUTTON_DPAD_LEFT, "weapon_draw")
	else:
		_held_btn(dev, JOY_BUTTON_LEFT_STICK, "dash")
		_tap_btn(dev, JOY_BUTTON_START, "menu")
		_held_btn(dev, JOY_BUTTON_DPAD_LEFT, "salve")
		_held_btn(dev, JOY_BUTTON_DPAD_RIGHT, "pill")


## Botón mantenido = acción mantenida (pulsación y soltada por flancos).
func _held_btn(dev: int, b: int, action: String) -> void:
	var now := _btn(dev, b)
	var was := bool(_btn_prev.get(b, false))
	if now and not was:
		_press(action)
	elif not now and was:
		_release(action)
	_btn_prev[b] = now


## Botón de toque = par pulsación/soltada en el flanco de bajada.
func _tap_btn(dev: int, b: int, action: String) -> void:
	var now := _btn(dev, b)
	var was := bool(_btn_prev.get(b, false))
	if now and not was:
		_tap(action)
	_btn_prev[b] = now


# ---------------------------------------------------------------------------
# Gatillos: LT guardia · RT salto de chakra. El juego los consume por
# polling y por evento, así que van por el doble camino de _press/_release.
# LT con contexto de sustitución (hitstun, derribado, aturdido o atado)
# manda la acción «substitute» del propio juego — que resuelve Kawarimi,
# Kai o Nawanuke según el estado, igual que su tecla — en vez de guardia.
# ---------------------------------------------------------------------------
func _triggers(dev: int) -> void:
	var lt := Input.get_joy_axis(dev, JOY_AXIS_TRIGGER_LEFT)
	if not _lt_on and lt >= TRIG_ON:
		_lt_on = true
		_lt_sub = _sub_context()
		if _lt_sub:
			_tap("substitute")
		else:
			_press("guard")
	elif _lt_on and lt <= TRIG_OFF:
		_lt_on = false
		if not _lt_sub:
			_release("guard")
		_lt_sub = false
	var rt := Input.get_joy_axis(dev, JOY_AXIS_TRIGGER_RIGHT)
	if not _rt_on and rt >= TRIG_ON:
		_rt_on = true
		_press("leap")
	elif _rt_on and rt <= TRIG_OFF:
		_rt_on = false
		_release("leap")


func _sub_context() -> bool:
	var p = _player()
	if p == null:
		return false
	var cb = p.get("combat")
	if cb != null:
		var act := String(cb.get("action"))
		if act == "hitstun" or act == "knockdown":
			return true
	if p.has_method("has_status"):
		for s in ["stun", "fear", "kokuangyo", "bind"]:
			if bool(p.has_status(s)):
				return true
	return false


# ---------------------------------------------------------------------------
# Movimiento: stick izquierdo analógico sobre las cuatro acciones del
# juego (Input.get_vector las lee con su fuerza). La zona muerta de esas
# acciones baja a MOVE_DEAD para que el stick responda fino; las teclas
# dan fuerza 1.0 y no notan el cambio.
# ---------------------------------------------------------------------------
func _movement(dev: int) -> void:
	var ax := Input.get_joy_axis(dev, JOY_AXIS_LEFT_X)
	var ay := Input.get_joy_axis(dev, JOY_AXIS_LEFT_Y)
	_set_move("forward", maxf(0.0, -ay))
	_set_move("back", maxf(0.0, ay))
	_set_move("left", maxf(0.0, -ax))
	_set_move("right", maxf(0.0, ax))


func _set_move(action: String, s: float) -> void:
	if not InputMap.has_action(action):
		return
	_fix_dead(action)
	var last := float(_move_last.get(action, 0.0))
	if absf(s - last) < 0.005 and (s > 0.0) == (last > 0.0):
		return
	_move_last[action] = s
	if s > 0.0:
		Input.action_press(action, s)
	else:
		Input.action_release(action)


func _release_movement() -> void:
	for a in ["forward", "back", "left", "right"]:
		if float(_move_last.get(a, 0.0)) > 0.0:
			Input.action_release(a)
			_move_last[a] = 0.0


func _fix_dead(action: String) -> void:
	if _dead_orig.has(action):
		return
	_dead_orig[action] = InputMap.action_get_deadzone(action)
	InputMap.action_set_deadzone(action, MOVE_DEAD)


func _restore_dead() -> void:
	for a in _dead_orig:
		if InputMap.has_action(String(a)):
			InputMap.action_set_deadzone(String(a), float(_dead_orig[a]))
	_dead_orig.clear()


# ---------------------------------------------------------------------------
# Cámara: stick derecho sobre el yaw/pitch del propio jugador — las mismas
# variables y el mismo clamp que escribe el ratón, con la sensibilidad de
# los ajustes del juego. Con una rueda abierta la cámara se congela (el
# stick derecho está seleccionando rebanada).
# ---------------------------------------------------------------------------
func _camera(dev: int, dt: float) -> void:
	if Wheel.is_open:
		return
	var p = _player()
	if p == null or not bool(_game.get("mouse_cap")):
		return
	var v := Vector2(Input.get_joy_axis(dev, JOY_AXIS_RIGHT_X), Input.get_joy_axis(dev, JOY_AXIS_RIGHT_Y))
	if v.length() < 0.18:
		return
	var st = _game.get("settings")
	var sens := 1.0
	var inv := 1.0
	if st is Dictionary:
		sens = float((st as Dictionary).get("sens", 1.0))
		inv = -1.0 if bool((st as Dictionary).get("invert_y", false)) else 1.0
	var rate := CAM_RATE * sens
	p.set("yaw", float(p.get("yaw")) - v.x * rate * dt)
	p.set("pitch", clampf(float(p.get("pitch")) - v.y * rate * dt * inv, -70.0, 60.0))


# ---------------------------------------------------------------------------
# Capa CW (View mantenido): cruceta ↓ interactuar y cruceta → dōjutsu con
# semántica de mantenido (la duración importa: el dōjutsu sostenido es el
# Susanoo del juego base); ← desenvainar y las tres rayitas = mapa van en
# _base_buttons. Mientras la capa está puesta, la máquina de gestos está
# apagada y sus flancos se sincronizan (ver _process).
# ---------------------------------------------------------------------------
func _layer_tick(dev: int) -> void:
	var dn := _btn(dev, JOY_BUTTON_DPAD_DOWN)
	if dn and not _int_prev:
		_press("interact")
	elif not dn and _int_prev:
		_release("interact")
	_int_prev = dn
	var rt := _btn(dev, JOY_BUTTON_DPAD_RIGHT)
	if rt and not _doj_prev:
		_press("dojutsu")
	elif not rt and _doj_prev:
		_release("dojutsu")
	_doj_prev = rt


func _layer_release() -> void:
	_release("interact")
	_release("dojutsu")
	_int_prev = false
	_doj_prev = false


## Barrita de ayudas de la capa: texto con la fuente del juego, visible
## solo mientras View está mantenido (la pinta _process).
func _build_layer_bar() -> void:
	_layer_bar = PanelContainer.new()
	_layer_bar.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_layer_bar.position = Vector2(14, -64)
	_layer_bar.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_layer_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.02, 0.02, 0.03, 0.78)
	sb.set_corner_radius_all(8)
	sb.set_border_width_all(1)
	sb.border_color = Color(1.0, 0.95, 0.88, 0.35)
	sb.content_margin_left = 12
	sb.content_margin_right = 12
	sb.content_margin_top = 8
	sb.content_margin_bottom = 8
	_layer_bar.add_theme_stylebox_override("panel", sb)
	var l := Label.new()
	l.text = "CAPA CW   ·   View+↓ Interactuar   ·   View+← Desenvainar   ·   View+→ Dōjutsu   ·   View+clic stick izq. Posturas   ·   View+tres rayitas Mapa"
	l.add_theme_font_override("font", _lz_ui_font())
	l.add_theme_font_size_override("font_size", 14)
	l.add_theme_color_override("font_color", Color(0.95, 0.93, 0.89))
	_layer_bar.add_child(l)
	_layer_bar.visible = false
	_canvas.add_child(_layer_bar)


func _lz_ui_font() -> Font:
	if _lzfx == null:
		_lzfx = load("res://scripts/core/lazy_fx.gd")
	return _lzfx.g("UI").font(false)


# ---------------------------------------------------------------------------
# Máquina de gestos (portada de la versión completa, player.gd):
# toque = acción inmediata; mantener (HOLD_MS) = rueda radial.
#   LB/RB     toque: jutsu cargado de su rueda | mantener: su rueda
#   LB+RB     (2º botón dentro de CHORD_MS) toque: cargado de la rueda 3 |
#             mantener: rueda 3
#   B         toque: lanzar herramienta | mantener: rueda de herramientas
#             (soltar SELECCIONA, no lanza)
#   cruceta ↑ toque: «gates» (el toque de modos del juego) | mantener:
#             rueda de modos
#   cruceta ↓ toque: Lay Low | mantener: cargar chakra
# Cada rueda de jutsus ES una build del juego (rueda n = build n-1): su
# contenido son los jutsus asignados y aprendidos de esa build, sin cambiar
# la build activa. Soltar con el stick fuera del centro lanza lo marcado y
# lo deja «cargado» en ese botón; en el centro (sin haber marcado), cancela.
# ---------------------------------------------------------------------------
func _gestures_reset() -> void:
	if Wheel.is_open:
		Wheel.close_wheel()
	if _pw_down_charge:
		_pw_charge_stop()
	_pw_lb_ms = 0
	_pw_rb_ms = 0
	_pw_b_ms = 0
	_pw_down_ms = 0
	_pw_up_ms = 0
	_pw_chord = false
	_pw_down_charge = false
	_pw_wheel = 0
	_pw_wheel_items.clear()


func _gestures_tick(dev: int) -> void:
	var now := Time.get_ticks_msec()
	var lb := _btn(dev, JOY_BUTTON_LEFT_SHOULDER)
	var rb := _btn(dev, JOY_BUTTON_RIGHT_SHOULDER)
	var bb := _btn(dev, JOY_BUTTON_B)
	var dn := _btn(dev, JOY_BUTTON_DPAD_DOWN)
	# --- LB / RB: ruedas 1 y 2; a la vez (acorde) = rueda 3 ---
	if _pw_wheel == 0:
		if lb and not _pw_lb_prev:
			_pw_lb_ms = now
			if _pw_rb_ms > 0 and now - _pw_rb_ms <= CHORD_MS:
				_pw_chord = true
		if rb and not _pw_rb_prev:
			_pw_rb_ms = now
			if _pw_lb_ms > 0 and now - _pw_lb_ms <= CHORD_MS:
				_pw_chord = true
		if _pw_chord:
			if lb and rb and now - maxi(_pw_lb_ms, _pw_rb_ms) >= HOLD_MS:
				_open_jutsu_wheel(3)
		elif _pw_lb_ms > 0 and lb and now - _pw_lb_ms >= HOLD_MS:
			_open_jutsu_wheel(1)
		elif _pw_rb_ms > 0 and rb and now - _pw_rb_ms >= HOLD_MS:
			_open_jutsu_wheel(2)
	if not lb and _pw_lb_prev:
		_bumper_released(1, now)
	if not rb and _pw_rb_prev:
		_bumper_released(2, now)
	_pw_lb_prev = lb
	_pw_rb_prev = rb
	# --- B: toque = herramienta; mantener = rueda de herramientas ---
	if _pw_wheel == 0 and bb and not _pw_b_prev:
		_pw_b_ms = now
	if _pw_wheel == 0 and _pw_b_ms > 0 and bb and now - _pw_b_ms >= HOLD_MS:
		_open_tool_wheel()
	if not bb and _pw_b_prev:
		if _pw_wheel == 4:
			_resolve_tool_wheel()
		elif _pw_b_ms > 0:
			# Con una rueda de jutsus abierta el toque se descarta. El
			# lanzamiento va como EVENTO sintético de «throw»: lo
			# intercepta lo mismo que interceptaba el botón real (la
			# bestia montada, el trabajo de misión, el Gedō) y
			# PlayerCombat acaba en throw_tool() como siempre.
			if _pw_wheel == 0 and now - _pw_b_ms < HOLD_MS:
				_tap("throw")
			_pw_b_ms = 0
	_pw_b_prev = bb
	# --- cruceta ↑: toque = «gates»; mantener = rueda de modos ---
	var up := _btn(dev, JOY_BUTTON_DPAD_UP)
	if _pw_wheel == 0 and up and not _pw_up_prev:
		_pw_up_ms = now
	if _pw_wheel == 0 and _pw_up_ms > 0 and up and now - _pw_up_ms >= HOLD_MS:
		_open_modes_wheel()
	if not up and _pw_up_prev:
		if _pw_wheel == 5:
			_resolve_modes_wheel()
		elif _pw_up_ms > 0:
			if now - _pw_up_ms < HOLD_MS:
				_tap("gates")   # player_modes cuenta su mantenido: <0.45 s = Modes.tap()
			_pw_up_ms = 0
	_pw_up_prev = up
	# --- cruceta ↓: toque = Lay Low; mantener = cargar chakra ---
	# (con la rueda de modos abierta el stick derecho selecciona: la ↓ no
	# puede robar el gesto ni arrancar la carga)
	if _pw_wheel == 5:
		_pw_dn_prev = dn
		return
	if dn and not _pw_dn_prev:
		_pw_down_ms = now
		_pw_down_charge = false
	if _pw_down_ms > 0 and dn and not _pw_down_charge and now - _pw_down_ms >= HOLD_MS:
		_pw_charge_start()
	if not dn and _pw_dn_prev:
		if _pw_down_charge:
			_pw_charge_stop()
		elif _pw_down_ms > 0 and now - _pw_down_ms < HOLD_MS:
			_tap("lay_low")
		_pw_down_ms = 0
	_pw_dn_prev = dn


## La carga de chakra se consume por polling (is_action_pressed), así que
## basta el estado; se añade el evento para el único consumidor por
## evento: la técnica 3 de la bestia montada (BeastCloak.handle_input).
func _pw_charge_start() -> void:
	_press("charge")
	_pw_down_charge = true


func _pw_charge_stop() -> void:
	_release("charge")
	_pw_down_charge = false


## Soltada de LB (w = 1) o RB (w = 2): resuelve la rueda abierta, el toque
## del acorde o el toque simple, según el estado.
func _bumper_released(w: int, now: int) -> void:
	if _pw_wheel >= 1 and _pw_wheel <= 3:
		if _pw_wheel == 3:
			# la rueda del acorde se resuelve al soltar AMBOS botones
			if not _btn(_device(), JOY_BUTTON_LEFT_SHOULDER) and not _btn(_device(), JOY_BUTTON_RIGHT_SHOULDER):
				_resolve_jutsu_wheel(3)
		elif _pw_wheel == w:
			_resolve_jutsu_wheel(w)
		# soltar el otro bumper con una rueda abierta no hace nada
		if w == 1:
			_pw_lb_ms = 0
		else:
			_pw_rb_ms = 0
		return
	if _pw_wheel != 0:
		# la rueda de herramientas o la de modos está abierta: se descarta
		_pw_chord = false
		_pw_lb_ms = 0
		_pw_rb_ms = 0
		return
	if _pw_chord:
		# toque del acorde: lanza el cargado de la rueda 3 y consume ambos
		if now - maxi(_pw_lb_ms, _pw_rb_ms) < HOLD_MS:
			_cast_loaded(3)
		_pw_chord = false
		_pw_lb_ms = 0
		_pw_rb_ms = 0
		return
	if w == 1:
		if _pw_lb_ms > 0 and now - _pw_lb_ms < HOLD_MS:
			_cast_loaded(1)
		_pw_lb_ms = 0
	else:
		if _pw_rb_ms > 0 and now - _pw_rb_ms < HOLD_MS:
			_cast_loaded(2)
		_pw_rb_ms = 0


# ---------------------------------------------------------------------------
# Contenido y resolución de las ruedas (portado de la versión completa)
# ---------------------------------------------------------------------------
## Jutsus asignados en la build build_i (0-2) y aprendidos, sin duplicados
## y en el orden de las ranuras. La build activa se lee de profile["slots"];
## las demás, de profile["builds"] (la misma fórmula de builds.gd).
func _build_items(build_i: int) -> Array:
	var pr: Dictionary = _game.get("profile")
	var slots: Array = []
	if build_i == int(_builds.index()):
		slots = pr.get("slots", []) as Array
	else:
		var builds: Array = pr.get("builds", []) as Array
		if build_i < builds.size() and builds[build_i] is Dictionary:
			slots = (builds[build_i] as Dictionary).get("slots", []) as Array
	var learned: Array = (pr.get("learned", []) as Array) + _lz("SpecialSlots").refresh(pr)
	var el_colors: Dictionary = _lz("UI").ELEMENT_COLORS
	var items: Array = []
	var seen := {}
	for s in slots:
		var jid := String(s) if s != null else ""
		if jid == "" or seen.has(jid) or not jid in learned:
			continue
		seen[jid] = true
		var j: Dictionary = (_data.get("jutsu") as Dictionary).get(jid, {})
		if j.is_empty():
			continue
		items.append({"id": jid, "name": _lz("Lang").t(String(j.get("name", jid))),
			"short": _short_name(String(j.get("name", jid))),
			"color": el_colors.get(String(j.get("element", "")), el_colors[""]), "loaded": false,
			"icon": _lz("Icons").tex(String(_lz("UI").ELEMENT_ICONS.get(String(j.get("element", "")), "chakra")))})
	return items


## Nombre corto de rebanada: el mismo recorte que las ranuras del HUD.
func _short_name(raw: String) -> String:
	return _lz("Lang").t(raw).split(":")[-1].split("(")[0].strip_edges()


func _open_jutsu_wheel(w: int) -> void:
	var items := _build_items(w - 1)
	if items.is_empty():
		_hud.msg("Rueda %d: esa build no tiene jutsus aprendidos asignados" % w, Color(1.0, 0.8, 0.6), 1.6)
		_pw_chord = false
		_pw_lb_ms = 0
		_pw_rb_ms = 0
		return
	var loaded := _loaded_jutsu(w, items)
	for it in items:
		it["loaded"] = String(it["id"]) == loaded
	_pw_wheel = w
	_pw_wheel_items[w] = items
	Wheel.open_wheel(items, String(_builds.label(w - 1)), "Suelta para lanzar")


func _resolve_jutsu_wheel(w: int) -> void:
	var idx := Wheel.selected_index()
	var items: Array = _pw_wheel_items.get(w, [])
	Wheel.close_wheel()
	_pw_wheel = 0
	_pw_wheel_items.erase(w)
	_pw_chord = false
	_pw_lb_ms = 0
	_pw_rb_ms = 0
	if idx >= 0 and idx < items.size():
		var jid := String(items[idx]["id"])
		_set_loaded(w, jid)   # lo elegido queda «cargado» en este botón
		var p = _player()
		if p != null and _can_cast(p):
			p.get("combat").begin_cast(jid)


## Toque de LB/RB/acorde: lanza el jutsu cargado de esa rueda.
func _cast_loaded(w: int) -> void:
	var items := _build_items(w - 1)
	if items.is_empty():
		return
	var jid := _loaded_jutsu(w, items)
	var p = _player()
	if jid != "" and p != null and _can_cast(p):
		p.get("combat").begin_cast(jid)


## Los lanzamientos directos respetan los dos bloqueos que PlayerCombat
## aplica a toda su entrada: el trabajo de misión y montar el Gedō Mazō.
func _can_cast(p) -> bool:
	return not bool(_mwork.active()) and not p.has_meta("gedo_ride")


## El cargado vigente de la rueda w: el guardado si sigue en la build; si
## no, el primer jutsu de la rueda. Se guarda en el mismo archivo y con el
## mismo formato que la versión completa (user://striker_wheels.json).
func _loaded_jutsu(w: int, items: Array) -> String:
	_loaded_load()
	var jid := String(_pw_loaded.get("w%d" % w, ""))
	if jid != "":
		for it in items:
			if String(it["id"]) == jid:
				return jid
	return String(items[0]["id"]) if not items.is_empty() else ""


func _set_loaded(w: int, jid: String) -> void:
	_loaded_load()
	_pw_loaded["w%d" % w] = jid
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify(_pw_loaded))


func _loaded_load() -> void:
	if _pw_loaded_ok:
		return
	_pw_loaded_ok = true
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if f == null:
		return
	var parsed = JSON.parse_string(f.get_as_text())
	if parsed is Dictionary:
		_pw_loaded = parsed


func _open_tool_wheel() -> void:
	var pr: Dictionary = _game.get("profile")
	var sel := String(pr.get("throw_sel", "kunai"))
	var items: Array = []
	for id in _pcombat.throw_tools():
		var tid := String(id)
		if not bool(_pcombat.tool_on(tid)):   # solo las utilizables, como el ciclo de la T
			continue
		var nm := String((_data.get("items") as Dictionary).get(tid, {}).get("name", tid))
		items.append({"id": tid, "name": nm, "short": _short_name(nm),
			"color": _lz("UI").ELEMENT_COLORS[""], "loaded": tid == sel,
			"icon": _lz("Icons").tex(String(TOOL_ICONS.get(tid, "kunai")))})
	if items.is_empty():
		_hud.msg("Sin herramientas lanzables", Color(1.0, 0.8, 0.6), 1.6)
		_pw_b_ms = 0
		return
	_pw_wheel = 4
	_pw_wheel_items[4] = items
	Wheel.open_wheel(items, "Herramientas", "Suelta para elegir")


func _resolve_tool_wheel() -> void:
	var idx := Wheel.selected_index()
	var items: Array = _pw_wheel_items.get(4, [])
	Wheel.close_wheel()
	_pw_wheel = 0
	_pw_wheel_items.erase(4)
	_pw_b_ms = 0
	if idx >= 0 and idx < items.size():
		var tid := String(items[idx]["id"])
		_game.get("profile")["throw_sel"] = tid   # seleccionar NO es lanzar
		_hud.msg("Herramienta: %s" % String(items[idx]["name"]), Color(0.85, 0.9, 1.0), 1.2)


## Rueda de modos: todo el contenido y la ejecución salen de la API Modes
## del propio juego (la rueda solo elige; activar/subir/apagar lo hace
## Modes.tap()/hold() con sus guardas). Las especiales («Apagar», «Mundo
## mental», «Susanoo») se deciden ANTES de rellenar y su hueco queda
## RESERVADO (la corrección de la v0.9 de la versión completa): entran
## siempre que apliquen; el recorte, si lo hay, cae en los modos.
func _modes_items() -> Array:
	var M = _modes
	var owned: Array = M.owned_ids()
	var active_id := ""
	for id in owned:
		if bool(M.is_on(String(id))):
			active_id = String(id)
			break
	var ordered: Array = []
	if active_id != "":
		ordered.append(active_id)
	for id in owned:
		if String(id) != active_id:
			ordered.append(String(id))
	var specials: Array = []
	if bool(M.any_on()):
		specials.append({"id": "__off", "kind": "off", "name": "Apagar modo",
			"short": "Apagar", "color": Color(0.45, 0.45, 0.48), "loaded": false})
	if String(_beasts.player_jinchuriki()) != "":
		specials.append({"id": "__mind", "kind": "mind", "name": "Mundo mental",
			"short": "Mental", "color": Color(0.35, 0.4, 0.85), "loaded": false})
	var pr: Dictionary = _game.get("profile")
	if int(_susanoo.max_tier(pr)) > 0:
		var cur := int(_susanoo.cur_tier(pr))
		specials.append({"id": "__susanoo", "kind": "susanoo",
			"name": "Susanoo · %d/%d" % [cur, int(_susanoo.max_tier(pr))],
			"short": "Susanoo %d" % cur, "color": Color(0.55, 0.3, 0.75), "loaded": false})
	var items: Array = []
	var mode_cap := maxi(0, 8 - specials.size())
	for id in ordered:
		if items.size() >= mode_cap:
			break
		var nm := String(_lz("Lang").t(String(M.name_of(id))))
		var st := _mode_state(id)
		items.append({"id": id, "kind": "mode",
			"name": nm + (" · " + st if st != "" else ""), "short": _short_name(nm),
			"color": MODE_COLORS.get(id, Color(0.85, 0.78, 0.6)), "loaded": bool(M.is_on(id))})
	items.append_array(specials)
	return items


## Estado visible de un modo activo: nivel del manto, puerta o tier bijū.
func _mode_state(id: String) -> String:
	if not bool(_modes.is_on(id)):
		return ""
	var p = _player()
	var m = null
	if p != null and p.get("combat") != null:
		m = p.get("combat").get("modes")
	match id:
		"cloak":
			if m != null and m.get("cloak") != null:
				return "Nv %d" % int(m.get("cloak").get("level"))
		"gates":
			if m != null:
				return "Puerta %d" % int(m.get("gates"))
		"biju_chakra", "biju_link", "biju_baryon":
			return "Tier %d" % int(_lz("BijuModes").tier)
	return "Activo"


func _open_modes_wheel() -> void:
	var items := _modes_items()
	if items.is_empty():
		_hud.msg("Sin modos disponibles", Color(1.0, 0.8, 0.6), 1.6)
		_pw_up_ms = 0
		return
	_pw_wheel = 5
	_pw_wheel_items[5] = items
	Wheel.open_wheel(items, "Modos", "Suelta para aplicar")


func _resolve_modes_wheel() -> void:
	var idx := Wheel.selected_index()
	var items: Array = _pw_wheel_items.get(5, [])
	Wheel.close_wheel()
	_pw_wheel = 0
	_pw_wheel_items.erase(5)
	_pw_up_ms = 0
	if idx < 0 or idx >= items.size():
		return   # abrir y soltar sin apuntar = cancelar
	var it: Dictionary = items[idx]
	var M = _modes
	match String(it.get("kind", "")):
		"mode":
			M.select(String(it["id"]))
			M.tap()
		"off":
			_modes_turn_off(M)
		"mind":
			# Con un modo activo, primero se apaga por la vía normal y
			# luego se entra por el camino del juego (hold_closed trae
			# sus guardas: en combate avisa o pasa a transformación).
			if bool(M.any_on()):
				_modes_turn_off(M)
			var p = _player()
			if p != null and p.get("combat") != null:
				var md = p.get("combat").get("modes")
				if md != null and md.get("cloak") != null:
					md.get("cloak").hold_closed()
		"susanoo":
			_susanoo_cycle()


## Apaga el modo activo por el camino del juego: Modes.hold() apaga el
## modo SELECCIONADO, así que primero se selecciona el que esté activo.
func _modes_turn_off(M) -> void:
	var act := ""
	for id in M.owned_ids():
		if bool(M.is_on(String(id))):
			act = String(id)
			break
	if act == "":
		act = String(M.selected())
	if act != "":
		M.select(act)
		M.hold()


## Rebanada Susanoo: sube la etapa preferida en 1 (en el tope vuelve a 1)
## escribiendo tier_pref en el perfil — el mismo valor que escribe el
## panel del juego. Si está invocado, se reinvoca con la etapa nueva.
func _susanoo_cycle() -> void:
	var pr: Dictionary = _game.get("profile")
	var mx := int(_susanoo.max_tier(pr))
	if mx <= 0:
		return
	var cur := int(_susanoo.cur_tier(pr))
	var nxt := cur + 1 if cur < mx else 1
	var cfg: Dictionary = _susanoo.config(pr)
	cfg["tier_pref"] = nxt
	var p = _player()
	var eyes = null
	if p != null and p.get("combat") != null and p.get("combat").get("modes") != null:
		eyes = p.get("combat").get("modes").get("eyes")
	if eyes != null and eyes.get("susanoo") != null:
		eyes._end_susanoo()
		eyes._start_susanoo()
	_hud.msg("Susanoo: etapa %d — %s" % [nxt, String(_lz("Lang").t(_susanoo.TIER_NAMES[nxt]))], Color(0.8, 0.6, 1.0), 1.8)


# ---------------------------------------------------------------------------
# Diálogos: en el juego base la B no cerraba (el cierre vivía solo en la
# ruta de Esc) y ningún diálogo recibía el foco. Aquí: B con diálogo
# abierto llama a Hud.close_dialog() — el mismo cierre que hace Esc — y
# la primera opción recibe el foco para navegar con la cruceta y elegir
# con A (ui_accept/ui_cancel llevan el mando vía _ensure_ui_actions).
# ---------------------------------------------------------------------------
func _dialog_branch(dev: int) -> void:
	var b := _btn(dev, JOY_BUTTON_B)
	if b and not _dlg_b_prev:
		_hud.close_dialog()
		_dlg_b_prev = b
		_dlg_was = false
		return
	_dlg_b_prev = b
	if not _dlg_was:
		_dlg_was = true
		_dlg_focus_ms = Time.get_ticks_msec()
		_focus_dialog_deferred()
	elif Time.get_ticks_msec() - _dlg_focus_ms > 350:
		# segundo intento por si el diálogo aún se estaba construyendo
		_dlg_focus_ms = Time.get_ticks_msec() + 100000
		if get_viewport().gui_get_focus_owner() == null:
			_focus_dialog()


func _focus_dialog_deferred() -> void:
	call_deferred("_focus_dialog")


func _focus_dialog() -> void:
	if _hud == null or not bool(_hud.dialog_open()):
		return
	var layer = _hud.get("dialog_layer")
	if layer != null:
		_focus_first_button(layer)


func _focus_first_button(n: Node) -> bool:
	if n is Button:
		var b := n as Button
		if b.visible and not b.disabled and b.focus_mode != Control.FOCUS_NONE:
			b.grab_focus()
			return true
	for c in n.get_children():
		if _focus_first_button(c):
			return true
	return false


# ---------------------------------------------------------------------------
# Completar ui_* con el mando: el juego base retira el stick analógico de
# ui_* (anti-drift del autor) y los menús quedan a medias sin eventos de
# botón. Se añaden SOLO eventos de botón (A/B/cruceta/LB/RB) — el stick
# sigue fuera, como quiere el autor — y se retiran al desactivar el mod.
# Keys.setup() no toca ui_* y el borrado de main.gd es solo de eventos de
# eje y corre una vez al arrancar: estos eventos sobreviven.
# ---------------------------------------------------------------------------
func _ensure_ui_actions() -> void:
	var want := {
		"ui_accept": JOY_BUTTON_A, "ui_cancel": JOY_BUTTON_B,
		"ui_up": JOY_BUTTON_DPAD_UP, "ui_down": JOY_BUTTON_DPAD_DOWN,
		"ui_left": JOY_BUTTON_DPAD_LEFT, "ui_right": JOY_BUTTON_DPAD_RIGHT,
		"ui_focus_prev": JOY_BUTTON_LEFT_SHOULDER, "ui_focus_next": JOY_BUTTON_RIGHT_SHOULDER,
	}
	var done := true
	for a in want:
		if not InputMap.has_action(a):
			done = false
			continue
		var found := false
		for e in InputMap.action_get_events(a):
			if e is InputEventJoypadButton and (e as InputEventJoypadButton).button_index == want[a]:
				found = true
				break
		if not found:
			var ev := InputEventJoypadButton.new()
			ev.button_index = want[a]
			InputMap.action_add_event(a, ev)
			_ui_added.append([a, ev])
	_ui_ok = done
	_ui_next_ms = Time.get_ticks_msec() + 1000


func _remove_ui_actions() -> void:
	for pair in _ui_added:
		if InputMap.has_action(String(pair[0])):
			InputMap.action_erase_event(String(pair[0]), pair[1])
	_ui_added.clear()
