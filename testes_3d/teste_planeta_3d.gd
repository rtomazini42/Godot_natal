extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("direita"):
		$MeshInstance3D.rotate_y(-0.05)
	if Input.is_action_pressed("esquerda"):
		$MeshInstance3D.rotate_y(0.05)
	if Input.is_action_pressed("cima"):
		$MeshInstance3D.rotate_x(-0.05)
	if Input.is_action_pressed("baixo"):
		$MeshInstance3D.rotate_x(0.05)
