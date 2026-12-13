extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


var elapsed = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	elapsed += delta * 0.1
	$PointCharge.global_position = Vector3.RIGHT.rotated(Vector3.DOWN, elapsed) * 40
	$PointCharge2.global_position = Vector3.LEFT.rotated(Vector3.DOWN, elapsed) * 40
	$PointCharge3.global_position = Vector3.BACK.rotated(Vector3.DOWN, -elapsed) * 20
	$PointCharge4.global_position = Vector3.FORWARD.rotated(Vector3.DOWN, -elapsed) * 20
	
	for i in get_children():
		i.global_position.x *= 1.5
		i.global_position.z -= 30
		i.global_position.y = 80-20
