extends Node
signal fim_de_jogo
signal objeto_pego
signal lista_objetos
var velocidadeAtrator = 100
var grupos_objetos = ["baldes","caos","carros","gatos","humanos","macas","melancias","patos","peixes","raposas","tintas"]
# Called when the node enters the scene tree for the first time.
var para_pegar = []
func _ready() -> void:
	var temp_obj = grupos_objetos.duplicate()
	for i in range(5):
		var sorteado = temp_obj.pick_random()
		para_pegar.append(sorteado)
		temp_obj.erase(sorteado)
	inicio_jogo()


	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("pula"): #o outro projeto era pulo, preguiça de quebrar ele
		$AreaAbdu/faixe.set_visible(true)
		$AreaAbdu/faixe_part.set_emitting(true)
		for corpo in $AreaAbdu.get_overlapping_bodies():
			if corpo is RigidBody2D:
				corpo.apply_central_force(Vector2(0, -velocidadeAtrator * 25.0))
			#if corpo.name == "Raptado":
				#print("Capturado")
				#corpo.queue_free()
				
	else:
		$AreaAbdu/faixe_part.set_emitting(false)
		$AreaAbdu/faixe.set_visible(false)


func _on_area_abdu_body_entered(body: Node2D) -> void:
	print(body.get_name())

var grupos_pegos = []
func _on_nave_area_body_entered(body: Node2D) -> void:
	#grupos_pegos.append(body.get_groups())
	for grupo in body.get_groups():
		if not grupos_pegos.has(grupo):
			grupos_pegos.append(grupo)
			if body.is_in_group("baldes"):
				aviso_objeto_pego("baldes")
				body.queue_free()

	print(grupos_pegos)
	
func finalizar():
	fim_de_jogo.emit("terminado")

func inicio_jogo():
	lista_objetos.emit(para_pegar)

func aviso_objeto_pego(obj_grp):
	para_pegar.erase(obj_grp)
	objeto_pego.emit(obj_grp)
