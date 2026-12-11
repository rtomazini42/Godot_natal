extends Node
var movendo = false
var pulando = false

func _process(delta: float) -> void:
	if movendo == true:
		$player.play("anda")
	elif pulando ==  true:
		$player.play("pula")
	else:
		$player.play("default")

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("direita"):
		print("direita")
		$player.set_flip_h(false)
		$planeta.rotate(-0.01)
		movendo = true
	elif Input.is_action_pressed("esquerda"):
		print("esquerda")
		$player.set_flip_h(true)
		movendo = true
	elif Input.is_action_pressed("pula"):
		print("pula")
		pulando = true
	else:
		movendo = false	
		pulando = false
