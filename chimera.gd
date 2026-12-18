extends CharacterBody3D


@onready var area_node: Area3D = $Area3D
const SPEED = 3.0
const JUMP_VELOCITY = 4.5

@onready var aggro_range: Area3D = $Aggro_range
@onready var carl: Node3D = get_node("/root/main/crawler carl/CharacterBody3D")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass




func _process(delta: float) -> void:
	if Global.chimera_health <= 0.0:
		Global.chimera_health = 50.0
		global_position.x = 0
		global_position.y = 1.0
		global_position.z = 0
	Global.chimera_x = global_position.x
	Global.chimera_y = global_position.y
	Global.chimera_z = global_position.z


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Check if carl is near enough to be in aggro range, an if he is move towards him.
	if aggro_range.overlaps_body(carl):
		var carl_direction = position.direction_to(carl.global_position)
		velocity.x = carl_direction.x * SPEED
		velocity.z = carl_direction.z * SPEED 
	else:
		velocity.x = 0
		velocity.z = 0
	
	
	
	move_and_slide()
		
