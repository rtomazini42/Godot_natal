extends Node
var tempo = 0
var objetos_caminho = "res://cenas/atores/objetos/"
var objetos_aq = "res://cenas/atores/objetos/peixes/"
var objetos =  []
var objetos_mar =  []
var objetos_pegar_string = []
var velocidade_maxima = 0.01   
var velocidade_minima = 0.002 
var velocidade = 0.01          

@onready var linha_2d: Line2D = $planeta_/Line2D
signal aviso_fim
#var objeto = ""
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#avisar("teste")
	#$Player.lista_objetos.connect(_on_lista_objetos_recebida)
	var dir = DirAccess.open(objetos_caminho)
	if dir:
		dir.list_dir_begin()
		var nome_arquivo = dir.get_next()
		while nome_arquivo != "":
			if not dir.current_is_dir() and (nome_arquivo.ends_with(".tscn") or nome_arquivo.ends_with(".tscn.remap")):
				var nome_limpo = nome_arquivo.replace(".remap", "")

				objetos.append(objetos_caminho + nome_limpo)
			
			# aqui deu trabalho
			nome_arquivo = dir.get_next()
			
		dir.list_dir_end()
		dir = DirAccess.open(objetos_aq)
	if dir:
		dir.list_dir_begin()
		var nome_arquivo = dir.get_next()
		while nome_arquivo != "":
			if not dir.current_is_dir() and (nome_arquivo.ends_with(".tscn") or nome_arquivo.ends_with(".tscn.remap")):
				var nome_limpo = nome_arquivo.replace(".remap", "")

				objetos_mar.append(objetos_aq + nome_limpo)
			
			# aqui deu trabalho
			nome_arquivo = dir.get_next()
			
		dir.list_dir_end()
	$Player.objeto_pego.connect(_on_player_objeto_pego)	
	#print(objetos)
	'''gerar_objetos(12, "terra",0)
	gerar_objetos(12, "terra",1)
	gerar_objetos(12, "terra",2)
	gerar_objetos(12, "terra",3)
	gerar_objetos(4, "agua",1)
	gerar_objetos(4, "agua",2)
	gerar_objetos(4, "agua",3)
	gerar_objetos(4, "agua",0)'''
	distribuir_objetos_no_mundo()
	atualizar_objetivo()

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("direita"):
		$Player/Sprite2D.set_rotation_degrees(15)
		if not $Player/som_andando.playing:
			$Player/som_andando.play()
		$planeta_.rotate(-velocidade)
	elif Input.is_action_pressed("esquerda"):
		$Player/Sprite2D.set_rotation_degrees(-15)
		if not $Player/som_andando.playing:
			$Player/som_andando.play()
		$planeta_.rotate(velocidade)
	else:
		$Player/som_andando.stop()
		$Player/Sprite2D.set_rotation_degrees(0)


'''func gerar_objetos(quantidade: int):
	var linhas_terra = [$planeta_/LinhaTerra,$planeta_/LinhaTerra2,$planeta_/LinhaTerra3,$planeta_/LinhaTerra4]
	var linhas_agua = [$planeta_/LinePeixe_1,$planeta_/LinePeixe_2,$planeta_/LinePeixe_3,$planeta_/LinePeixe_4]
	#if linha_2d == null or linha_2d.points.size() < 2:
	#	return
	
	var curva = Curve2D.new()
	for ponto in linha_2d.points:
		curva.add_point(ponto)
	

	var comprimento_total = curva.get_baked_length()
	#var espacamento = comprimento_total / (quantidade - 1)
	var posicoes_usadas = 0
	
	for objeto_caminho in objetos:
		if posicoes_usadas >= quantidade:
			break
		var objeto_carregado = load(objeto_caminho) 
		if objeto_carregado:
			var distancia_aleatoria = randf_range(0.0, comprimento_total)
			var posicao_na_linha = curva.sample_baked(distancia_aleatoria)
			
			var novo_objeto = objeto_carregado.instantiate()
			novo_objeto.position = linha_2d.position + posicao_na_linha
			$planeta_.add_child(novo_objeto)
			
			posicoes_usadas += 1
	var restante = quantidade - posicoes_usadas
	for i in range(restante):
		var cena_aleatoria_caminho = objetos[randi() % objetos.size()]
		var cena_carregada = load(cena_aleatoria_caminho)
		if cena_carregada:
			var distancia_aleatoria = randf_range(0.0, comprimento_total)
			var posicao_na_linha = curva.sample_baked(distancia_aleatoria)
			
			var novo_objeto = cena_carregada.instantiate()
			novo_objeto.position = linha_2d.position + posicao_na_linha
			#novo_objeto.set_rotation()
			$planeta_.add_child(novo_objeto)
		#add_child(novo_objeto)'''

'''func gerar_objetos(quantidade: int, tipo_terreno: String, num: int):
	var linhas_terra = [$planeta_/LinhaTerra, $planeta_/LinhaTerra2, $planeta_/LinhaTerra3, $planeta_/LinhaTerra4]
	var linhas_agua = [$planeta_/LinePeixe_1, $planeta_/LinePeixe_2, $planeta_/LinePeixe_3, $planeta_/LinePeixe_4]

	var linhas_disponiveis = []
	var lista_de_arquivos = [] 

	if tipo_terreno == "terra":
		linhas_disponiveis = linhas_terra
		lista_de_arquivos = objetos
	elif tipo_terreno == "agua":
		linhas_disponiveis = linhas_agua
		lista_de_arquivos = objetos_mar
	else:
		push_error("Tipo de terreno inválido!")
		return
		
	var linha_2d = linhas_disponiveis[num]

	if linha_2d == null or linha_2d.points.size() < 2:
		return
		
	var curva = Curve2D.new()
	for ponto in linha_2d.points:
		curva.add_point(ponto)
	
	var comprimento_total = curva.get_baked_length()
	
	
	for objeto_caminho in lista_de_arquivos:
		if posicoes_usadas >= quantidade:
			break
			
		var objeto_carregado = load(objeto_caminho)
		if objeto_carregado:
			var distancia_aleatoria = randf_range(0.0, comprimento_total)
			var posicao_na_linha = curva.sample_baked(distancia_aleatoria)
			
			var novo_objeto = objeto_carregado.instantiate()
			novo_objeto.position = linha_2d.position + posicao_na_linha
			$planeta_.add_child(novo_objeto)
			
			posicoes_usadas += 1
			
	var restante = quantidade - posicoes_usadas
	for i in range(restante):
		if lista_de_arquivos.size() == 0:
			break
			
		var cena_aleatoria_caminho = lista_de_arquivos[randi() % lista_de_arquivos.size()]
		var cena_carregada = load(cena_aleatoria_caminho)
		if cena_carregada: #"Ain, vai ser um projeto simples"
			var distancia_aleatoria = randf_range(0.0, comprimento_total)
			var posicao_na_linha = curva.sample_baked(distancia_aleatoria)
			
			var novo_objeto = cena_carregada.instantiate()
			novo_objeto.position = linha_2d.position + posicao_na_linha
			$planeta_.add_child(novo_objeto)'''
			
func distribuir_objetos_no_mundo():
	var linhas_terra = [$planeta_/LinhaTerra, $planeta_/LinhaTerra2, $planeta_/LinhaTerra3, $planeta_/LinhaTerra4]
	var linhas_agua = [$planeta_/LinePeixe_1, $planeta_/LinePeixe_2, $planeta_/LinePeixe_3, $planeta_/LinePeixe_4]

	var fila_spawn_terra = objetos.duplicate()
	fila_spawn_terra.shuffle() 
	
	var total_terra_desejado = 75 # colocar aqui
	while fila_spawn_terra.size() < total_terra_desejado and objetos.size() > 0:
		fila_spawn_terra.append(objetos[randi() % objetos.size()])
		
	for objeto_caminho in fila_spawn_terra:
		var linha_sorteada = linhas_terra[randi() % linhas_terra.size()]
		colocar_objeto_na_linha(objeto_caminho, linha_sorteada)
	
	var fila_spawn_agua = objetos_mar.duplicate()
	fila_spawn_agua.shuffle()
	
	var total_agua_desejado = 6
	while fila_spawn_agua.size() < total_agua_desejado and objetos_mar.size() > 0:
		fila_spawn_agua.append(objetos_mar[randi() % objetos_mar.size()])
		
	for peixe_caminho in fila_spawn_agua:
		var linha_sorteada = linhas_agua[randi() % linhas_agua.size()]
		colocar_objeto_na_linha(peixe_caminho, linha_sorteada)


func colocar_objeto_na_linha(caminho_objeto: String, linha_2d: Line2D):
	if linha_2d == null or linha_2d.points.size() < 2:
		return
		
	var curva = Curve2D.new()
	for ponto in linha_2d.points:
		curva.add_point(ponto)
		
	var comprimento_total = curva.get_baked_length()
	var objeto_carregado = load(caminho_objeto)
	
	if objeto_carregado:
		var distancia_aleatoria = randf_range(0.0, comprimento_total)
		var posicao_na_linha = curva.sample_baked(distancia_aleatoria)
		
		var novo_objeto = objeto_carregado.instantiate()
		novo_objeto.position = linha_2d.position + posicao_na_linha
		
		var ponto_central_xy = $planeta_.position #melhor que consigo com isso
		
		
		var ponto_centro = Vector2(0, 0) 
		

		var direcao_para_fora = (novo_objeto.position - ponto_centro).normalized()
		
		
		novo_objeto.rotation = direcao_para_fora.angle() + (PI / 2)

		
		$planeta_.add_child(novo_objeto)





func atualizar_objetivo():
	$Lista_objetos/lista_txt.text = "Objetos:\n"
	
	for item in objetos_pegar_string:
		$Lista_objetos/lista_txt.text = $Lista_objetos/lista_txt.text + item.left(-1) + "\n"

func avisar(texto_aviso):
	$aviso/avisotexto.text = texto_aviso
	$aviso.set_visible(true)
	$aviso/TimerAviso.start(0)


func _on_player_fim_de_jogo() -> void:
	tempo = int($Label/tempo_txt.text)
	aviso_fim.emit(tempo)


func _on_player_lista_objetos(para_pegar: Array) -> void:
	objetos_pegar_string = [] #baita gambiarra, hein
	for grupo in para_pegar:
		objetos_pegar_string.append(grupo)
		#print("Precisamos pegar ", grupo)
	atualizar_objetivo()
	
func _on_player_objeto_pego(objeto_name) -> void:
	objetos_pegar_string.erase(objeto_name)
	velocidade = velocidade * 0.9
	velocidade = max(velocidade, velocidade_minima)
	atualizar_objetivo()
	#print("pegando no pai::: "+ obj_grp)
	#print(objetos_pegar_string)
	#objetos_pegar_string.erase(obj_grp)
	#atualizar_objetivo()
	#print("Atual " + str(objetos_pegar_string))
	#if objetos_pegar_string.is_empty():
		#_on_player_fim_de_jogo()
	#pass


func _on_timer_timeout() -> void:
	$aviso.set_visible(false)
