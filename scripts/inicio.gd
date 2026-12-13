extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("direita"):
		$Player/Sprite2D.set_rotation_degrees(-15)
		$planeta_.rotate(0.05)
	elif Input.is_action_pressed("esquerda"):
		$Player/Sprite2D.set_rotation_degrees(15)
		$planeta_.rotate(-0.02)
	else:
		$Player/Sprite2D.set_rotation_degrees(0)
