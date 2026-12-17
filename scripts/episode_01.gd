extends Node2D
## ZERO DAWN — Episode 01 animatic foundation.
## Temporary procedural artwork only; replace with approved original assets.

const EPISODE_LENGTH := 600.0
const BEATS := [
	{"time": 0.0, "title": "THE FIRST DAWN", "line": "လွန်ခဲ့သော နှစ်ပေါင်းများစွာက… အာရုဏ်ပြည်၏ ကောင်းကင်ကို အလင်းတစ်ခုက ဖြတ်တောက်ခဲ့သည်။"},
	{"time": 30.0, "title": "THE KINGDOM OF ARUN", "line": "ထိုနေ့နောက်ပိုင်း သမိုင်းစာမျက်နှာများ ပျောက်ဆုံးသွားခဲ့သည်။"},
	{"time": 110.0, "title": "REN", "line": "ရဲန် — အတိတ်ကို မမှတ်မိသော လူငယ်တစ်ဦး။"},
	{"time": 190.0, "title": "THE FORBIDDEN CHRONICLE", "line": "သမိုင်းဆိုတာ ရေးထားတာတိုင်း အမှန်မဟုတ်ဘူး၊ ရဲန်။"},
	{"time": 270.0, "title": "THE INTRUDER", "line": "အဲဒီကျောက်စာကို မဖတ်နဲ့။ ဖတ်ပြီးသွားရင် မင်းနာမည်ကို သူတို့လည်း သိသွားလိမ့်မယ်။"},
	{"time": 330.0, "title": "THE FIRST CLASH", "line": "ငါ့နာမည်ကို ဘယ်သူက ဖျောက်ထားတာလဲ?"},
	{"time": 440.0, "title": "THE REVELATION", "line": "ပထမအရုဏ်ကို ကယ်တင်ရှင်က မဖန်တီးခဲ့ဘူး… ဖျက်ဆီးသူက ဖန်တီးခဲ့တာ။"},
	{"time": 530.0, "title": "THE VEILED KING", "line": "ရဲန်ကို အသက်ရှင်လျက် ခေါ်လာခဲ့။"}
]

var elapsed := 0.0
var playing := true
var hud_visible := true
var current_beat := 0

func _process(delta: float) -> void:
	if playing:
		elapsed = minf(elapsed + delta, EPISODE_LENGTH)
	_update_beat()
	queue_redraw()

func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	match event.keycode:
		KEY_SPACE:
			playing = not playing
		KEY_RIGHT:
			_go_to_next_beat()
		KEY_LEFT:
			_go_to_previous_beat()
		KEY_R:
			elapsed = 0.0
			playing = true
		KEY_H:
			hud_visible = not hud_visible

func _update_beat() -> void:
	var found := 0
	for index in range(BEATS.size()):
		if elapsed >= float(BEATS[index]["time"]):
			found = index
	current_beat = found

func _go_to_next_beat() -> void:
	var next_index := mini(current_beat + 1, BEATS.size() - 1)
	elapsed = float(BEATS[next_index]["time"])

func _go_to_previous_beat() -> void:
	var previous_index := maxi(current_beat - 1, 0)
	elapsed = float(BEATS[previous_index]["time"])

func _draw() -> void:
	var screen := get_viewport_rect().size
	var w := screen.x
	var h := screen.y
	var progress := clampf(elapsed / EPISODE_LENGTH, 0.0, 1.0)
	draw_rect(Rect2(Vector2.ZERO, screen), Color(0.018, 0.025, 0.075))
	draw_rect(Rect2(0, h * 0.48, w, h * 0.52), Color(0.10, 0.075, 0.13))
	draw_circle(Vector2(w * 0.76, h * 0.28), h * 0.105, Color(0.92, 0.72, 0.48, 0.88))
	for i in range(42):
		var sx := fposmod(float(i * 173 + 37), w)
		var sy := fposmod(float(i * 97 + 19), h * 0.53)
		draw_circle(Vector2(sx, sy), 1.5 if i % 3 == 0 else 1.0, Color(0.9, 0.88, 0.78, 0.7))
	_draw_mountains(w, h)
	_draw_arun_silhouette(w, h)
	_draw_ren_silhouette(w, h, progress)
	if hud_visible:
		_draw_hud(w, h)

func _draw_mountains(w: float, h: float) -> void:
	var far := PackedVector2Array([
		Vector2(0, h * 0.62), Vector2(w * 0.14, h * 0.40),
		Vector2(w * 0.28, h * 0.61), Vector2(w * 0.43, h * 0.43),
		Vector2(w * 0.60, h * 0.64), Vector2(w * 0.78, h * 0.42),
		Vector2(w, h * 0.63), Vector2(w, h), Vector2(0, h)
	])
	draw_colored_polygon(far, Color(0.045, 0.055, 0.105))
	var near := PackedVector2Array([
		Vector2(0, h * 0.78), Vector2(w * 0.2, h * 0.63),
		Vector2(w * 0.42, h * 0.82), Vector2(w * 0.66, h * 0.64),
		Vector2(w, h * 0.79), Vector2(w, h), Vector2(0, h)
	])
	draw_colored_polygon(near, Color(0.018, 0.025, 0.052))

func _draw_arun_silhouette(w: float, h: float) -> void:
	var base_y := h * 0.79
	for i in range(5):
		var x := w * (0.12 + float(i) * 0.17)
		var building_w := w * 0.075
		draw_rect(Rect2(x, base_y - h * 0.15, building_w, h * 0.15), Color(0.025, 0.026, 0.045))
		draw_colored_polygon(PackedVector2Array([
			Vector2(x - building_w * 0.12, base_y - h * 0.15),
			Vector2(x + building_w * 0.5, base_y - h * 0.27),
			Vector2(x + building_w * 1.12, base_y - h * 0.15)
		]), Color(0.025, 0.026, 0.045))
	draw_rect(Rect2(0, base_y, w, h - base_y), Color(0.012, 0.018, 0.035))

func _draw_ren_silhouette(w: float, h: float, progress: float) -> void:
	var x := w * (0.48 + sin(progress * TAU) * 0.015)
	var y := h * 0.79
	var body := Color(0.012, 0.014, 0.025)
	draw_circle(Vector2(x, y - h * 0.19), h * 0.035, body)
	draw_colored_polygon(PackedVector2Array([
		Vector2(x - w * 0.025, y - h * 0.16),
		Vector2(x + w * 0.025, y - h * 0.16),
		Vector2(x + w * 0.045, y),
		Vector2(x - w * 0.045, y)
	]), body)
	draw_line(Vector2(x + w * 0.035, y - h * 0.12), Vector2(x + w * 0.105, y - h * 0.30), Color(0.42, 0.55, 0.72), 4.0)

func _draw_hud(w: float, h: float) -> void:
	var beat: Dictionary = BEATS[current_beat]
	var font := ThemeDB.fallback_font
	draw_rect(Rect2(0, h * 0.80, w, h * 0.20), Color(0.008, 0.012, 0.028, 0.78))
	draw_string(font, "ZERO DAWN  /  EPISODE 01", Vector2(w * 0.055, h * 0.86), HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(0.82, 0.78, 0.68))
	draw_string(font, str(beat["title"]), Vector2(w * 0.055, h * 0.905), HORIZONTAL_ALIGNMENT_LEFT, -1, 30, Color(0.96, 0.83, 0.61))
	draw_string(font, str(beat["line"]), Vector2(w * 0.055, h * 0.95), HORIZONTAL_ALIGNMENT_LEFT, w * 0.89, 24, Color(0.94, 0.93, 0.89))
	var stamp := "%02d:%02d / 10:00" % [int(elapsed) / 60, int(elapsed) % 60]
	draw_string(font, stamp, Vector2(w * 0.82, h * 0.86), HORIZONTAL_ALIGNMENT_RIGHT, w * 0.12, 20, Color(0.85, 0.84, 0.80))
	draw_rect(Rect2(0, h - 5, w, 5), Color(0.18, 0.17, 0.21))
	draw_rect(Rect2(0, h - 5, w * (elapsed / EPISODE_LENGTH), 5), Color(0.78, 0.57, 0.34))
	if not playing:
		draw_string(font, "PAUSED", Vector2(w * 0.5 - 55, h * 0.16), HORIZONTAL_ALIGNMENT_CENTER, 110, 28, Color(1.0, 0.88, 0.68))
