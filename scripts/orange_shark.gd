extends CharacterBody2D

var path_follow: PathFollow2D
var speed: float = 100.0   # pixels per second

func start_moving(pf: PathFollow2D):
	path_follow = pf
	scale = Vector2(0.1, 0.1)  # start tiny

func _process(delta):
	if path_follow:
		# Move along path
		path_follow.progress += speed * delta

		# Scale up gradually based on progress
		var t = path_follow.progress_ratio
		scale = Vector2(0.1, 0.1).lerp(Vector2(1, 1), t)

		# Despawn at end
		if path_follow.progress_ratio >= 1.0:
			queue_free()
			path_follow.queue_free()
