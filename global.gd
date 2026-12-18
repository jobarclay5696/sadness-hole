extends Node

var money = 10000.0
var shop_visible: bool = false

var carl_health = 20.0
var perm_carl_health = 20.0
var carl_dead: bool = true

var chimera_health = 50.0
var carl_line_of_sight = ""
var attack_ready = false

var chimera_x = 0.0
var chimera_y = 0.0
var chimera_z = 0.0

var carl_x = 0.0
var carl_y = 0.0 
var carl_z = 0.0

var close: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
