extends Node2D

const icicles_scene = preload("res://scenes/icicle.tscn")
const present_scene = preload("res://scenes/present.tscn")

const SPACING_MIN = 389.0
const SPACING_MAX = 676.0

const SPAWN_AHEAD = 1500.0
const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_icicle_x = 900.0
var icicle_list = []

var score = 0
var game_over = false
var can_restart = false

var boing_wait = 0
var boing = true

@onready var player = $Player
@onready var borders = $Boundaries
@onready var score_label = $UI/ScoreLabel
@onready var message_label = $UI/MessageLabel

func _process(delta: float) -> void:
	if player.started and not game_over:
		message_label.hide()
	
	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += randf_range(SPACING_MIN, SPACING_MAX)

	if icicle_list.size() > 0 and icicle_list[0].position.x < player.position.x - 1000.0:
		icicle_list.pop_front().queue_free()
	
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()

func spawn_icicles(x: float) -> void:
	var icicle = icicles_scene.instantiate()
	icicle.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	icicle.scored.connect(_on_scored)
	if (randf() > 0.83 and boing_wait == 0) or boing:
		boing = false
		boing_wait = 5
		var present = present_scene.instantiate()
		icicle.add_child(present)
		present.powerup.connect(player.on_power)
	elif boing_wait > 0:
		boing_wait -= 1

	add_child(icicle)
	icicle_list.append(icicle)

func _on_scored() -> void:
	score += 1
	score_label.text = str(score)

func _on_player_died() -> void:
	game_over = true
	message_label.text = "oh no, you lost all the presents :(\npress space to try again"
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true
