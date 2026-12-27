extends Label

var elapsed_seconds: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	elapsed_seconds += delta
	text = "Time: " + str(int(elapsed_seconds)) + "s"
	pass
