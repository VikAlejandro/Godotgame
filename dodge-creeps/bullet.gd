extends Node2D

@export var speed = 200.0

var direction = Vector2.ZERO

func _ready():
	add_to_group("bullets")

func _process(delta):
	position += direction * speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		if area.shield_active:
			print("EL ESCUDO BLOQUEÓ LA BALA")
			queue_free()
			return

		area.hide()
		area.hit.emit()
		queue_free()
