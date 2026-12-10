extends Area3D
@onready var prompt: Label3D = $Label3D 
signal item_collected
var player_nearby: bool = false
var hardcodingfunny: int = -2
func _ready() -> void:
	print("ready")
	
	

		

func _process(_delta: float) -> void:
	if hardcodingfunny <= 0:
		#print(player_nearby)
		player_nearby = false
		
		
	if player_nearby == true and Input.is_action_just_pressed("use"):
		print("gabagoo")
		Global.shop_visible = !Global.shop_visible
		collect()

func _on_body_entered(_body: Node3D) -> void:
	hardcodingfunny += 1
	print("on body entered shop")
	player_nearby = true
	#prompt.show()
	

func _on_body_exited(_body: Node3D) -> void:
	hardcodingfunny -= 1
	print("on body exited shop")
	player_nearby = false
	Global.shop_visible = false

func collect() -> void:
	item_collected.emit()
	print("Item opened")
