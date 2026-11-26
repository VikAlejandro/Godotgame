extends Node

@export var mob_scene: PackedScene
@export var shield_scene: PackedScene
@export var shield_interval = 8.0

var score

func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$ShieldTimer.stop()

	get_tree().call_group("mobs", "queue_free")
	get_tree().call_group("bullets", "queue_free")
	get_tree().call_group("shield", "queue_free")

	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()

func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	get_tree().call_group("mobs", "queue_free")
	$HUD.update_score(score)
	$HUD.show_message("Get Ready...")
	$Music.play()


func _on_mob_timer_timeout():
	# Create a new instance of the Mob scene.
	var mob = mob_scene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position

	# Set the mob's direction perpendicular to the path direction.
	var direction = mob_spawn_location.rotation + PI / 2

	# Add some randomness to the direction.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# Choose the velocity for the mob.
	var velocity = Vector2(randf_range(100.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# Spawn the mob by adding it to the Main scene.
	add_child(mob)
	
	mob.add_to_group("mobs")


func _on_score_timer_timeout():
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()
	$ShieldTimer.start()

func _ready():
	pass


func _on_shield_timer_timeout():
	var shield = shield_scene.instantiate()

	var screen_size = get_viewport().get_visible_rect().size

	shield.position = Vector2(
		randf_range(50, screen_size.x - 50),
		randf_range(50, screen_size.y - 50)
	)

	add_child(shield)
	
