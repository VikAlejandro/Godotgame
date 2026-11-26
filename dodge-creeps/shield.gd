extends Node2D

func _ready():
	add_to_group("shield")

func _on_area_entered(area: Area2D):
	if area.is_in_group("player"):
		area.activate_shield()
		queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	print("ALGO TOCÓ EL ESCUDO")

	if area.is_in_group("player"):
		print("ES EL PLAYER")
		area.activate_shield()
		queue_free()
