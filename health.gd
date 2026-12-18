extends Label

var close: bool = false
var attack_timer = 0.0
var x: bool = false
var y: bool = false
var z: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Global.carl_health -= 1
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	text = str(Global.carl_health) + " / "+ str(Global.perm_carl_health)
	
	if ((Global.carl_x - Global.chimera_x) < 1.5 and (Global.carl_x - Global.chimera_x) > 0.0)  or (((Global.carl_x - Global.chimera_x) > -1.5 and (Global.carl_x - Global.chimera_x) < 0.0)):
		x = true
		

	else:
		x = false
		

		
	#if ((Global.carl_y - Global.chimera_y) < 0.5 and (Global.carl_y - Global.chimera_y) > 0.0)  or (((Global.carl_y - Global.chimera_y) > -0.5 and (Global.carl_y - Global.chimera_y) < 0.0)):
		#y = true
		#print(y)
	#else:
		#y = false
		#print(y)
		
	if ((Global.carl_z - Global.chimera_z) < 1.5 and (Global.carl_z - Global.chimera_z) > 0.0)  or (((Global.carl_z - Global.chimera_z) > -1.5 and (Global.carl_z - Global.chimera_z) < 0.0)):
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
		print(Global.close)
		Global.close = true
		if attack_timer <= 0.0:
			Global.carl_health = 4.0
			#Global.carl_health = 20.0
			attack_timer = 180.0
	else:
		print(Global.close)
		Global.close = false
	#print("still running")
	
