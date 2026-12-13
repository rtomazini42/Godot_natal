extends Node
@onready var menu_inicial = $MenuInicial
var jogo_inicio = preload("res://cenas/inicio.tscn")
var cena_menu : PackedScene = null
var cena_atual: Node = menu_inicial
var cena_final: PackedScene = null
var tempo_segundos = 0
#play_apertado.emit("play_apertado")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cena_atual = menu_inicial
	#if OS.has_feature("web_android") or OS.has_feature("web_ios"):
	if is_mobile_browser():
		$controles_celular.set_visible(true)
		#print("sim")
	else:
		#$controles_celular.set_visible(false)
		print("não")
	#$controles_celular.set_visible(true)
	#menu_inicial.play_apertado.connect(_on_menu_inicial_play_apertado)
	
func is_mobile_browser() -> bool:
	return OS.has_feature("web_android") or OS.has_feature("web_ios")
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




'''func finalizar():
	cena_final = preload("res://cenas/final.tscn")
	cena_final.dados(tempo_segundos)
	cena_final.recomecar.connect(_on_menu_inicial_play_apertado)'''
	


#var cena_atual: Node = null #guardar para o futuro projeto
func trocar_cena(nova_cena_pack: PackedScene):
	if cena_atual != null:
		cena_atual.queue_free()
	var nova_cena = nova_cena_pack.instantiate()
	add_child(nova_cena)
	cena_atual = nova_cena
	return nova_cena

func _on_menu_inicial_play_apertado():
	var nova_cena = trocar_cena(jogo_inicio)
	nova_cena.aviso_fim.connect(_on_player_fim_de_jogo)
	

'''func _on_player_fim_de_jogo(tempo):
	trocar_cena(cena_final)
	#cena_final.dados(tempo)'''
	
func _on_menu_inicial_recomecar_apertado():
	print("recomecando")
	
func finalizar():
	cena_final = preload("res://cenas/final.tscn")
	var instancia_final = cena_final.instantiate()
	if instancia_final.has_method("dados"):
		instancia_final.dados(tempo_segundos)
	if instancia_final.has_signal("recomecar"):
		instancia_final.recomecar.connect(_on_menu_inicial_recomecar)

	if cena_atual != null:
		cena_atual.queue_free()
	add_child(instancia_final)
	cena_atual = instancia_final


	

func _on_player_fim_de_jogo(tempo):
	tempo_segundos = tempo
	finalizar()

func _on_menu_inicial_recomecar():
	cena_menu = preload("res://cenas/menu_inicial.tscn")
	var instancia_menu = cena_menu.instantiate()
	instancia_menu.play_apertado.connect(_on_menu_inicial_play_apertado)
	tempo_segundos = 0
	if cena_atual != null: #deve ter maneira mais fácil de fazer isso!
		cena_atual.queue_free()
	add_child(instancia_menu)
	cena_atual = instancia_menu







func _on_button_button_down() -> void:
	var ev := InputEventAction.new()
	ev.action = "esquerda"
	ev.pressed = true
	Input.parse_input_event(ev)



func _on_button_2_button_down() -> void:
	var ev := InputEventAction.new()
	ev.action = "direita"
	ev.pressed = true
	Input.parse_input_event(ev)


func _on_button_3_button_down() -> void:
	var ev := InputEventAction.new()
	ev.action = "pula"
	ev.pressed = true
	Input.parse_input_event(ev)





func _on_button_button_up() -> void:
	var ev := InputEventAction.new()
	ev.action = "esquerda"
	ev.pressed = false
	Input.parse_input_event(ev)


func _on_button_2_button_up() -> void:
	var ev := InputEventAction.new()
	ev.action = "direita"
	ev.pressed = false
	Input.parse_input_event(ev)


func _on_button_3_button_up() -> void:
	var ev := InputEventAction.new()
	ev.action = "pula"
	ev.pressed = false
	Input.parse_input_event(ev)
