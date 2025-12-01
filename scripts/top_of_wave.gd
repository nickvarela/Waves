extends Node2D

@onready var line: Line2D = $WaveLine
var original_points: PackedVector2Array = []
var amplitude := 1.0
var frequency := 0.1
var phase := 0.0
var speed := 5.0

func _ready():
	# Store the original points defined in the editor
	original_points = line.points.duplicate()
	set_process(true)

func _process(delta):
	phase += speed * delta
	var new_points: PackedVector2Array = []
	
	for i in range(original_points.size()):
		var point = original_points[i]
		var x = point.x
		var y = point.y
		
		# Apply sine wave only if not the last point
		if i < original_points.size() - 1:
			y += amplitude * sin(frequency * x + phase)
		
		new_points.append(Vector2(x, y))
	
	line.points = new_points
