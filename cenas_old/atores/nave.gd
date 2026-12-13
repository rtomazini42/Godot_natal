extends RigidBody2D
#obrigado pelo tutorial derdrache

@export var currentplanet : StaticBody2D

@onready var ray_cast_2d = $RayCast2D #não entendi direito pq não posso acessar direto
@export var gravidade_planeta: float = 400.0

const velocidade = 20
const pulo = -400 #retirar, mas deixar no teste


func _physics_process(delta: float) -> void:
	var direcao = Input.get_axis("esquerda","direita")
	var direcaoPlaneta = global_position.direction_to(currentplanet.global_position)
	var forca = Vector2.ZERO
	if Input.is_action_pressed("pula"): #o outro projeto era pulo, preguiça de quebrar ele
		$nave_colisor/ColorRect.set_visible(true)
		$nave_colisor/Timer.start()
	
	if direcao:
		forca += direcaoPlaneta.orthogonal() * velocidade * direcao
		#animacao?
		
	#apply_central_impulse(forca)
	apply_central_force(direcaoPlaneta * gravidade_planeta)
	look_at(currentplanet.global_position)


func _on_floor():
	if ray_cast_2d.is_colliding(): return true
	
func _integrate_forces(state):
	rotation_degrees = 0


func _on_timer_timeout() -> void:
	$nave_colisor/ColorRect.set_visible(false)


func _on_area_2d_area_entered(area: Area2D) -> void:
	print(area.name)
