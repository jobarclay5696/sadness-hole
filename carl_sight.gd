extends RayCast3D

var collider
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	collider = get_collider()
	
	#print(get_collider())
	if collider != null and collider.name == "Chimera":
		Global.carl_line_of_sight = "Chimera"
	else: 
		Global.carl_line_of_sight = ""
	
