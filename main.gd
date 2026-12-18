extends Node2D

const W := 960.0
const H := 540.0
const PLAYER_X := 220.0
const RADIUS := 16.0
const GRAVITY := 850.0
const IMPULSE := -325.0
const SPEED := 190.0
const GATE_WIDTH := 70.0
const GAP := 188.0
const SPACING := 300.0
const BACKGROUND = preload("res://assets/background.png")
const DRONE = preload("res://assets/drone.png")
const GATE = preload("res://assets/gate.png")
const FONT = preload("res://assets/Inter_400Regular.ttf")
const BOLD = preload("res://assets/Inter_700Bold.ttf")
var y := 270.0
var velocity := 0.0
var score := 0
var best := 0
var gates: Array[Dictionary] = []
var gate_index := 0
var mode := "ready"
var centers := [265.0, 220.0, 305.0, 250.0, 320.0, 245.0, 205.0, 285.0]

func _ready() -> void:
	reset()
	if "--capture" in OS.get_cmdline_user_args():
		capture_demo()
		get_tree().quit()

func reset() -> void:
	y = 270.0
	velocity = 0.0
	score = 0
	mode = "ready"
	gates.clear()
	gate_index = 0
	for i in range(4):
		add_gate(620.0 + i * SPACING)

func add_gate(x: float) -> void:
	gates.append({"x": x, "center": centers[gate_index % centers.size()], "passed": false})
	gate_index += 1

func boost() -> void:
	if mode == "lost":
		reset()
		mode = "playing"
	velocity = IMPULSE
	if mode == "ready":
		mode = "playing"

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and (event.keycode == KEY_SPACE or event.keycode == KEY_UP):
		boost()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		boost()
	elif event is InputEventScreenTouch and event.pressed:
		boost()

func step(dt: float) -> void:
	if mode != "playing":
		return
	velocity += GRAVITY * dt
	y += velocity * dt
	for gate in gates:
		gate.x -= SPEED * dt
		var top: float = gate.center - GAP / 2
		var bottom: float = gate.center + GAP / 2
		if PLAYER_X + RADIUS > gate.x and PLAYER_X - RADIUS < gate.x + GATE_WIDTH and (y - RADIUS < top or y + RADIUS > bottom):
			mode = "lost"
		if not gate.passed and gate.x + GATE_WIDTH < PLAYER_X - RADIUS:
			gate.passed = true
			score += 1
			best = maxi(best, score)
	if y - RADIUS < 75 or y + RADIUS > H - 44:
		mode = "lost"
	if gates[0].x + GATE_WIDTH < -20:
		gates.pop_front()
		add_gate(gates[-1].x + SPACING)

func _physics_process(delta: float) -> void:
	step(delta)
	queue_redraw()

func _draw() -> void:
	draw_texture_rect(BACKGROUND, Rect2(0, 0, W, H), false)
	for gate in gates:
		var top: float = gate.center - GAP / 2
		var bottom: float = gate.center + GAP / 2
		draw_texture_rect(GATE, Rect2(gate.x, 74, GATE_WIDTH, top - 74), false)
		draw_texture_rect(GATE, Rect2(gate.x, bottom, GATE_WIDTH, H - 44 - bottom), false)
		draw_rect(Rect2(gate.x - 5, top - 12, GATE_WIDTH + 10, 12), Color("#f7b76a"))
		draw_rect(Rect2(gate.x - 5, bottom, GATE_WIDTH + 10, 12), Color("#f7b76a"))
	draw_texture_rect(DRONE, Rect2(PLAYER_X - 46, y - 26, 80, 52), false)
	draw_string(BOLD, Vector2(28, 32), "AERO / CORREDOR ORBITAL", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#e9f4ff"))
	draw_string(FONT, Vector2(28, 54), "MODO DE VOO • PROTÓTIPO", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#8aacc5"))
	draw_string(FONT, Vector2(758, 27), "PORTAIS", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#8aacc5"))
	draw_string(BOLD, Vector2(758, 55), "%02d" % score, HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("#98e7f5"))
	draw_string(FONT, Vector2(862, 27), "RECORDE", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#8aacc5"))
	draw_string(BOLD, Vector2(862, 55), "%02d" % best, HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("#e9f4ff"))
	draw_string(FONT, Vector2(28, 521), "ESPAÇO / CLIQUE / TOQUE  ·  IMPULSO", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#91b5cd"))
	if mode != "playing":
		draw_rect(Rect2(250, 176, 460, 165), Color(0.03, 0.055, 0.12, 0.94))
		draw_rect(Rect2(250, 176, 460, 165), Color("#5eb1c8"), false, 2)
		var title := "PRONTO PARA DECOLAR" if mode == "ready" else "SINAL INTERROMPIDO"
		draw_string(BOLD, Vector2(480 - BOLD.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x / 2, 237), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("#e9f4ff"))
		var msg := "Pressione espaço ou toque para iniciar" if mode == "ready" else "Espaço ou toque para tentar de novo"
		draw_string(FONT, Vector2(480 - FONT.get_string_size(msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x / 2, 282), msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#98e7f5"))

# Deterministic replay for technical verification; not enabled in normal play.
func capture_demo() -> void:
	reset()
	mode = "playing"
	var frames: Array = []
	for frame in range(600):
		var target := 270.0
		for gate in gates:
			if gate.x + GATE_WIDTH >= PLAYER_X - RADIUS:
				target = gate.center
				break
		if y > target + 32 and velocity > 50:
			boost()
		step(1.0 / 60.0)
		if frame % 3 == 0:
			frames.append({"y": y, "score": score, "best": best, "gates": gates.duplicate(true), "mode": mode})
		if mode == "lost":
			break
	var f := FileAccess.open("user://demo.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(frames))
	print("DEMO: frames=", frames.size(), " score=", score, " mode=", mode, " path=", ProjectSettings.globalize_path("user://demo.json"))
	# Verify collision and restart independently.
	y = 20
	step(1.0 / 60.0)
	assert(mode == "lost")
	boost()
	assert(mode == "playing" and score == 0 and velocity == IMPULSE)
