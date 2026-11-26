extends RigidBody2D

@export var bullet_scene: PackedScene
@export var shoot_chance = 0.3
@export var shoot_interval = 4.0

var player = null

func _ready():
	var mob_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	$AnimatedSprite2D.animation = mob_types.pick_random()
	$AnimatedSprite2D.play()

	player = get_tree().get_first_node_in_group("player")

	if randf() < shoot_chance:
		$ShootTimer.start(shoot_interval)


func _on_shoot_timer_timeout():

	if player == null:
		return

	var bullet = bullet_scene.instantiate()

	bullet.global_position = global_position

	var direction = (player.global_position - global_position).normalized()

	bullet.direction = direction

	get_tree().current_scene.add_child(bullet)


func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
