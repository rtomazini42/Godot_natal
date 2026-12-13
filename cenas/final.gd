extends Node2D
signal recomecar
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func dados(tempo_segundos):
	$tela_final/Ok.text = "Missão completa, recruta!\nTempo: " + str(tempo_segundos)
	if tempo_segundos < 10:
		$tela_final/Ok.text = "Missão completa, recruta! Tempo recorde!\nTempo: " + str(tempo_segundos)
		$tela_final/Cargo.text = "Recordista das galáxias"
	elif tempo_segundos < 35:
		$tela_final/Ok.text = "Missão completa, recruta! Bom tempo\nTempo: " + str(tempo_segundos)
		$tela_final/Cargo.text = "Almirante"
	elif tempo_segundos < 50:
		$tela_final/Ok.text = "Missão completa, recruta! Quase recorde\nTempo: " + str(tempo_segundos)
		$tela_final/Cargo.text = "Capitão"
	elif tempo_segundos < 65:
		$tela_final/Ok.text = "Missão completa, recruta! Bom trabalho!\nTempo: " + str(tempo_segundos)
		$tela_final/Cargo.text = "Mochileiro"
	elif tempo_segundos < 100:
		$tela_final/Ok.text = "Missão completa, recruta! Poderia ser melhor\nTempo: " + str(tempo_segundos)
		$tela_final/Cargo.text = "Abdutor"
	elif tempo_segundos < 130:
		$tela_final/Ok.text = "Missão completa, recruta! Ok\nTempo: " + str(tempo_segundos)
		$tela_final/Cargo.text = "Vorgon"
	elif tempo_segundos >= 130:
		$tela_final/Ok.text = "Missão completa, recruta! Mas muito atrasado!\nTempo: " + str(tempo_segundos)
		$tela_final/Cargo.text = "Funcionário mais o menos"
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	recomecar.emit()
