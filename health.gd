extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.carl_health += 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	#print("still running")
	text = "$" + str(Global.carl_health)
