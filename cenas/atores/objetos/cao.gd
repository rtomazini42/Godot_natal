extends RigidBody2D
var abduzindo = false
var roda = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var n = randi() % 8
	$AnimatedSprite2D.set_frame_and_progress(n,0.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		


func _on_timer_timeout() -> void:
	var posi = self.get_position()
	var pos_add = Vector2(3,-16)
	self.to_global(posi + pos_add)
	if !abduzindo:
		if roda:
			$AnimatedSprite2D.set_rotation_degrees(10)
			
		else:
			
			$AnimatedSprite2D.set_rotation_degrees(-10)
	roda = !roda
