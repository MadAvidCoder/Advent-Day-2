extends Line2D

var max_points = 0
var min_distance = 10.2

var active = false

@onready var last_pos = global_position
@onready var player = $"../Player"

func start_trail() -> void:
	clear_points()
	max_points = 32

func stop_trail() -> void:
	while max_points > 0:
		max_points -= 1
		await get_tree().create_timer(0.03).timeout

func _physics_process(delta: float) -> void:
	if max_points > 0:
		var pos = player.global_position
		if pos.distance_to(last_pos) >= min_distance:
			add_point(pos)
			last_pos = pos
			while get_point_count() > max_points:
				remove_point(0)
