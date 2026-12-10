extends Control

@onready var shop: Control = $Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.shop_visible == true:
		visible = true
	else: 
		visible = false
	
	if visible:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
	else:
		pass
		#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
