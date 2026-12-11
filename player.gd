extends  RigidBody2D
var movendo = false
var pulando = false
# adaptando do tutorial do derdrache
const velocidade = 20
const pulo = -500

func _process(delta: float) -> void:
	if movendo == true:
		$playerSprite.play("anda")
	elif pulando ==  true:
		$playerSprite.play("pula")
	else:
		$playerSprite.play("default")

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("direita"):
		print("direita")
		$playerSprite.set_flip_h(false)
		movendo = true
	elif Input.is_action_pressed("esquerda"):
		print("esquerda")
		$playerSprite.set_flip_h(true)
		movendo = true
	elif Input.is_action_pressed("pula"):
		print("pula")
		pulando = true
	else:
		movendo = false	
		pulando = false
