extends CanvasLayer

# Avisa al nodo Main que se pulsó el botón
signal start_game

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()

func show_game_over():
	show_message("Game Over")
	# Esperar a que MessageTimer termine la cuenta.
	await $MessageTimer.timeout

	$Message.text = "Dodge the Creeps!"
	$Message.show()
	# Pausa de 1 segundo antes de mostrar el botón.
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()

func update_score(score):
	$ScoreLabel.text = str(score)

	

func _on_message_timer_timeout():
	$Message.hide()

func _on_start_button_pressed() -> void:
	$StartButton.hide()
	start_game.emit()
