extends Camera3D

@export var bob_speed := 2.5
@export var bob_height := 0.035
@export var tilt_amount_deg := 0.35
@export var fov_pulse_deg := 1.2
@export var blend_speed := 6.0

var _time := 0.0
var _base_pos := Vector3.ZERO
var _base_rot := Vector3.ZERO
var _base_fov := 75.0

func _ready() -> void:
	_base_pos = position
	_base_rot = rotation_degrees
	_base_fov = fov

func _process(delta: float) -> void:
	var weight := 1.0 - exp(-blend_speed * delta)
	_time += delta * bob_speed
	var drift := cos(_time * 0.5)

	var target_pos := _base_pos + Vector3(drift * bob_height * 0.35, bob_height, 0.0)
	var target_rot := _base_rot + Vector3(tilt_amount_deg * 0.5, drift * tilt_amount_deg * 0.4, drift * tilt_amount_deg)
	var target_fov := _base_fov + fov_pulse_deg

	position = position.lerp(target_pos, weight)
	rotation_degrees = rotation_degrees.lerp(target_rot, weight)
	fov = lerp(fov, target_fov, weight)
