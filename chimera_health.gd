extends Label3D
var close: bool = false
var attack_timer = 0.0
var x: bool = false
var y: bool = false
var z: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	

# Called when the node enters the scene tree for the first time.

func _process(delta: float) -> void:
	text = str(Global.chimera_health) + " / 50.0"
	
	if ((Global.carl_x - Global.chimera_x) < 2.5 and (Global.carl_x - Global.chimera_x) > 0.0)  or (((Global.carl_x - Global.chimera_x) > -2.5 and (Global.carl_x - Global.chimera_x) < 0.0)):
		x = true
		

	else:
		x = false
		
		
	if ((Global.carl_z - Global.chimera_z) < 2.5 and (Global.carl_z - Global.chimera_z) > 0.0)  or (((Global.carl_z - Global.chimera_z) > -2.5 and (Global.carl_z - Global.chimera_z) < 0.0)):
		#print(Global.carl_z)
		#print(Global.chimera_z)
		z = true
		#print(z)
	else:
		z = false
		#print(Global.carl_z)
		#print(Global.chimera_z)
		#print(z)
		
	attack_timer -=1
	if x == true and z == true: # and y == true:
		Global.attack_ready = true
	
	else:
		Global.attack_ready = false
		
		

		
	#print("still running")
	

	
