extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var n = randi() % 10
	$AnimatedSprite2D.set_frame_and_progress(n,0.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
