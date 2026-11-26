extends Area2D

signal hit

@export var speed = 300 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.

var shield_active = false



func activate_shield():
	shield_active = true
	$ShieldEffect.show()
	$ShieldTimer.start()

func _ready():
	screen_size = get_viewport_rect().size
	hide()

func _process(delta):
	var velocity = Vector2.ZERO # The player's movement vector.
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
	

	if velocity.x > 0:
		$AnimatedSprite2D.animation = "right"
	elif velocity.x < 0:
		$AnimatedSprite2D.animation = "left"
	elif velocity.y > 0:
		$AnimatedSprite2D.animation = "down"
	elif velocity.y < 0:
		$AnimatedSprite2D.animation = "up"


func _on_body_entered(_body: Node2D):
	if shield_active:
		print("EL ESCUDO BLOQUEÓ EL ATAQUE")
		return

	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false


func _on_shield_timer_timeout():
	shield_active = false
	$ShieldEffect.hide()
	print("ESCUDO TERMINADO")
