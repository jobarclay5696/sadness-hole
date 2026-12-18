extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Start")
	#$AnimationPlayer.play("light on")
	#await get_tree().create_timer(2.1).timeout
	#print("1 second has passed")
	#$AnimationPlayer.stop()
	#lights()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#func lights() -> void:
	#var a = 1
	#while a == 1:
		#$AnimationPlayer.play("light on")
		#await get_tree().create_timer(0.5).timeout
		#$AnimationPlayer.play("light on")
		#await get_tree().create_timer(0.5).timeout
