extends Node
signal fim_de_jogo
signal objeto_pego
signal lista_objetos
var abduzindo = ""
var velocidadeAtrator = 100
var grupos_objetos = ["vacas","baldes","caos","carros","gatos","humanos","melancias","patos","peixes","raposas"]
# Called when the node enters the scene tree for the first time.
var para_pegar = []
func _ready() -> void:
	var temp_obj = grupos_objetos.duplicate()
	for i in range(6):
		var sorteado = temp_obj.pick_random()
		para_pegar.append(sorteado)
		temp_obj.erase(sorteado)
	inicio_jogo()
	print("Para pegar player: " + str(para_pegar))
	#debug


	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("pula"): #o outro projeto era pulo, preguiça de quebrar ele
		$AreaAbdu/faixe.set_visible(true)
		$AreaAbdu/faixe_part.set_emitting(true)
		if not $som_abducao.playing:
			$som_abducao.play()
			$oque_esta.play()
		for corpo in $AreaAbdu.get_overlapping_bodies():
			if corpo is RigidBody2D:
				#abduzindo = corpo.get_groups()[0]
				corpo.apply_central_force(Vector2(0, -velocidadeAtrator * 15.0))
			#print("abdzuindooo: " + corpo.get_groups()[0])
			#if corpo.name == "Raptado":
				#print("Capturado")
				#corpo.queue_free()
				
	else:
		$AreaAbdu/faixe_part.set_emitting(false)
		$AreaAbdu/faixe.set_visible(false)
		$som_abducao.stop()
		$oque_esta.stop()


func _on_area_abdu_body_entered(body: Node2D) -> void:
	if body.get_groups().is_empty():
		return
		
	abduzindo = body.get_groups()[0]
	print("abduzindo! " + abduzindo)
	match abduzindo:
		"humanos":
			$oque_esta.stream = load("res://assets/sounds_effects/sfxmint-battle-shout-05.mp3")
		"caos":
			$oque_esta.stream = load("res://assets/sounds_effects/Dog_Happy_Barks.mp3")
		"raposas":
			$oque_esta.stream = load("res://assets/sounds_effects/Fox_Yip.mp3")
		"carros":
			$oque_esta.stream = load("res://assets/sounds_effects/carr.wav")
		"gatos":
			$oque_esta.stream = load("res://assets/sounds_effects/Cat_Happy_Meow.mp3")	
		"patos":
			$oque_esta.stream = load("res://assets/sounds_effects/sfxmint-duck-quack-01.mp3")
		"vacas":
			$oque_esta.stream = load("res://assets/sounds_effects/sfxmint-cow-moo-05.wav")		
		_: 
			$oque_esta.stream = null 
			
	if $oque_esta.stream != null:
		$oque_esta.play()


var grupos_pegos = []
func _on_nave_area_body_entered(body: Node2D) -> void:
	#grupos_pegos.append(body.get_groups()[0])
	#for grupo in body.get_groups():
	if not grupos_pegos.has(body.get_groups()[0]):
		grupos_pegos.append(body.get_groups()[0])
		if body.is_in_group(body.get_groups()[0]):
			#print("Pegou o: " + body.get_groups()[0])
			#print("apagando" + str(body.get_groups()[0]))
			para_pegar.erase(str(body.get_groups()[0]))	
			aviso_objeto_pego(body.get_groups()[0])
			body.queue_free()
			lista_objetos.emit(para_pegar)
			
			
		#else:
		#	print("Já pegou: "+ str(body.get_groups()[0]))
	
	#for objeto in grupos_pegos:
	#	print("apagando" + str(objeto))
	#	para_pegar.erase(str(objeto))
	print("Para pegar: " + str(para_pegar))
	print("grupo: " + str(grupos_pegos))
	if len(para_pegar) == 0:
		finalizar()
	
func finalizar():
	fim_de_jogo.emit()

func inicio_jogo():
	lista_objetos.emit(para_pegar)

func aviso_objeto_pego(obj_grp):
	print("Objeto pego: " + str(obj_grp) + "!!!" )
	para_pegar.erase(obj_grp)
	objeto_pego.emit(obj_grp)


func _on_timer_timeout() -> void:
	#debug, deleto depois
	print("ok?")
	finalizar()
