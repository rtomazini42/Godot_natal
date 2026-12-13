extends Node
var movendo = false
var pulando = false
const velocidade = 120
const velocidadeAtrator = 100
var rotacao_planeta_neste_frame: float = 0.0 #gambiarra?


func _process(delta: float) -> void:
	if movendo == true:
		$player.play("anda")
	elif pulando ==  true:
		$player.play("pula")
	else:
		$player.play("default")

func _physics_process(delta: float) -> void:
	var pos: Vector2 = $player.get_position()
	movendo = false
	#var rot: float = $player.get_rotation_degrees()
	if Input.is_action_pressed("direita"):
		#print("direita")
		$player.set_flip_h(false)
		#pô, era efeito legal
		$Planeta.rotate(-0.05)
		#pos += Vector2(5,0)
		#$player.set_position(pos)
		#rot += 0.5
		#$player.set_rotation_degrees(rot)
		movendo = true
	if Input.is_action_pressed("esquerda"):
		#print("esquerda")
		$player.set_flip_h(true)
		#pos += Vector2(-5,0)
		#rot -= 0.5
		#$player.set_rotation_degrees(rot)
		#$player.set_position(pos)
		$Planeta.rotate(0.05)
		movendo = true
	if Input.is_action_pressed("cima"):
		#print("cima")
		pos += Vector2(0,-3)
		$player.set_position(pos)
		pulando = true
	if Input.is_action_pressed("baixo"):
		#print("baixo")
		pos += Vector2(0,+3)
		$player.set_position(pos)
		pulando = true
	if Input.is_action_pressed("pula"):
		#print("cima")
		pos += Vector2(0,-5)
		$player/abdutor/SpriteAbd.set_visible(true)
		#$player/atrator/CollisionShape2D.get_overlapping_areas()
		print($player/atrator.get_overlapping_areas())
		pulando = true
		for corpo in $player/atrator.get_overlapping_bodies():
			if corpo == $player or corpo == $Planeta or corpo == $Planeta/gravityPoint/CollisionShape2D:
				continue

			if corpo is RigidBody2D:
				corpo.apply_central_force(Vector2(0, -velocidadeAtrator * 25.0))
			elif corpo is Node2D:
				if Node2D.name == "gravityPoint":
					continue
				corpo.global_position.y -= velocidadeAtrator * delta

		for area in $player/atrator.get_overlapping_areas():
			if area == $player/abdutor or area == $player/atrator:
				continue
			area.global_position.y -= velocidadeAtrator * delta
	else:
		$player/abdutor/SpriteAbd.set_visible(false)
		movendo = false	
		pulando = false


func _on_collision_shape_2d_child_entered_tree(node: Node) -> void:
	if node == $Planeta:
		print("Planetou")


func _on_area_2d_body_entered(body: Node2D) -> void:
	var pos: Vector2 = $player.get_position()
	#print(body.name)
	if body.name == "Planeta":
		pos += Vector2(0,-25)
		$player.set_position(pos)


func _on_abdutor_area_entered(area: Area2D) -> void:
	print(area.name + "!!!")


func _on_abdutor_body_entered(body: Node2D) -> void:
	print(body.name + "!@!")
	
