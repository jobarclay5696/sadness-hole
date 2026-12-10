extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_pressed()-> void:
	print("i see you")
	if Global.money > 1600.0:
		Global.money -= 1600.0
		print(Global.money)
	else:
		print("damn you are broke")
	
