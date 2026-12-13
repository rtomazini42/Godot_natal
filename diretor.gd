extends Node
@onready var menu_inicial = $MenuInicial
var jogo_inicio = preload("res://cenas/inicio.tscn")
var cena_atual: Node = menu_inicial
#play_apertado.emit("play_apertado")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cena_atual = menu_inicial
	menu_inicial.play_apertado.connect(_on_menu_inicial_play_apertado)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



#var cena_atual: Node = null #guardar para o futuro projeto
func trocar_cena(nova_cena_pack: PackedScene):
	if cena_atual != null:
		cena_atual.queue_free()
	var nova_cena = nova_cena_pack.instantiate()
	add_child(nova_cena)
	cena_atual = nova_cena

func _on_menu_inicial_play_apertado(valor):
	trocar_cena(jogo_inicio)
