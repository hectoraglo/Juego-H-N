extends Area2D

signal coinCollected

func _ready():
	add_to_group("coins")

func _on_Coin2D_body_entered(body):
	if body.get_name() == "player":
		emit_signal("coinCollected")
		queue_free()
		pass # Replace with function body.
