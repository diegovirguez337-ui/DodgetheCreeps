extends Area2D

signal hit

@export var speed = 400 # Qué tan rápido se mueve el jugador (píxeles/seg).
var screen_size # Tamaño de la ventana del juego.

func _ready():
	screen_size = get_viewport_rect().size
	hide()




	
func _process(delta):
	var velocity = Vector2.ZERO # El vector de movimiento del jugador.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()

	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0


func _on_body_entered(_body: Node2D) -> void:
	hide() # El jugador desaparece al ser golpeado.
	hit.emit()
	# Debe ser diferido porque no se pueden cambiar propiedades de física durante un callback de física.
	$CollisionShape2D.set_deferred("disabled", true)

func game_over(score) -> void:
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	get_tree().call_group("mobs", "queue_free")
	$Music.play()

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
