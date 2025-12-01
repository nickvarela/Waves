extends Node

@export var spawn_paths: Array[Path2D]   # assign your 3 Path2D nodes
@export var spawn_interval: float = 2
@export var min_spawn_gap: float = 1   # extra buffer to prevent clustering

var enemy_scene: PackedScene = preload("res://scenes/orange_shark.tscn")
var last_spawn_time: float = -999.0

func _ready():
	var timer = Timer.new()
	timer.wait_time = spawn_interval
	timer.autostart = true
	timer.one_shot = false
	add_child(timer)
	timer.timeout.connect(spawn_enemy)

func spawn_enemy():
	# Rate limit check
	if (Time.get_ticks_msec() / 1000.0) - last_spawn_time < min_spawn_gap:
		return

	last_spawn_time = Time.get_ticks_msec() / 1000.0

	var path = spawn_paths[randi_range(0, spawn_paths.size() - 1)]
	var path_follow = PathFollow2D.new()
	path_follow.rotates = false
	path.add_child(path_follow)

	var enemy = enemy_scene.instantiate()
	path_follow.add_child(enemy)

	path_follow.progress_ratio = 0.0
	enemy.start_moving(path_follow)
