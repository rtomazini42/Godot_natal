extends Node
var tempo = 0
var objetos_caminho = "res://cenas/atores/objetos/"
var objetos =  []
var objetos_pegar_string = []
@onready var linha_2d: Line2D = $planeta_/Line2D
#var objeto = ""
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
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
		
	gerar_objetos(100)
	atualizar_objetivo()

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("direita"):
		$Player/Sprite2D.set_rotation_degrees(15)
		$planeta_.rotate(-0.01)
	elif Input.is_action_pressed("esquerda"):
		$Player/Sprite2D.set_rotation_degrees(-15)
		$planeta_.rotate(0.01)
	else:
		$Player/Sprite2D.set_rotation_degrees(0)


func gerar_objetos(quantidade: int):
	
	if linha_2d == null or linha_2d.points.size() < 2:
		return
	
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
			$planeta_.add_child(novo_objeto)
		#add_child(novo_objeto)

func atualizar_objetivo():
	$Lista_objetos/lista_txt.text = "Objetos:\n"
	for item in objetos_pegar_string:
		$Lista_objetos/lista_txt.text = $Lista_objetos/lista_txt.text + item.left(-1) + "\n"

func _on_player_fim_de_jogo() -> void:
	tempo = int($Label/tempo_txt.text)
	#tela final


func _on_player_lista_objetos(para_pegar: Array) -> void:
	for grupo in para_pegar:
		objetos_pegar_string.append(grupo)
		print("Precisamos pegar ", grupo)
	atualizar_objetivo()
	
func _on_player_objeto_pego(obj_grp) -> void:
	objetos_pegar_string.erase(obj_grp)
	atualizar_objetivo()
