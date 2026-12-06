extends Node

@export var mob_scene: PackedScene
var score

func _ready():
	$Player.hit.connect(game_over)

func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()

func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	get_tree().call_group("mobs", "queue_free")
	$Music.play()

func _on_score_timer_timeout():
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()

func _on_mob_timer_timeout():
	# Crear una nueva instancia de la escena Mob.
	var mob = mob_scene.instantiate()

	# Elegir una ubicación aleatoria en Path2D.
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	# Poner la posición del mob en esa ubicación.
	mob.position = mob_spawn_location.position

	# Dirección perpendicular a la dirección del camino.
	var direction = mob_spawn_location.rotation + PI / 2

	# Añadir algo de aleatoriedad a la dirección.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# Elegir la velocidad del mob.
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# Añadir el mob a la escena Main.
	add_child(mob)


func _on_player_hit() -> void:
	pass # Replace with function body.
