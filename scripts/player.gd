extends CharacterBody2D

signal died

var SPEED = 300.0
var GRAVITY = 1750.0
var FLAP_STRENGTH = -500.0

var started = false
var alive = true

@onready var sprite = $Sprite2D

func _physics_process(delta: float) -> void:
	if not alive:
		return
	
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true

	if not started:
		return
	
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	move_and_slide()

	sprite.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	
	if get_slide_collision_count() > 0:
		alive = false
		died.emit()

func on_power() -> void:
	$Timer.start()
	$"../Trail".start_trail()
	SPEED = 430.0
	GRAVITY = 1050.0
	FLAP_STRENGTH = -300.0
	var t = create_tween()
	t.tween_property(self, "scale", Vector2(0.4, 0.4), 0.25)
	t.set_trans(t.EASE_IN_OUT)

func _on_timer_timeout() -> void:
	SPEED = 300.0
	GRAVITY = 1750.0
	FLAP_STRENGTH = -500.0
	$"../Trail".stop_trail()
	var t = create_tween()
	t.tween_property(self, "scale", Vector2(1, 1), 0.77)
	t.set_trans(t.EASE_IN_OUT)
