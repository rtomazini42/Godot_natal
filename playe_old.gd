extends Node

var velocidadeAtrator = 100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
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


func _on_nave_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("baldes"): #agora só deixar generico
		body.queue_free()
		print("pego")
