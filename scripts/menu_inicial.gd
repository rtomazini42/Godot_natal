extends Node2D
signal play_apertado

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	print("apertou_play")
	play_apertado.emit()


func _on_button_2_pressed() -> void:
	$manual.set_visible(true)


func _on_button3_pressed() -> void:
	$sobre.set_visible(false)
	$manual.set_visible(false)


func _on_button_3_pressed() -> void:
	$sobre.set_visible(true)
