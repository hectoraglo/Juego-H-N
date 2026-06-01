extends Control



func _ready():
	$VBoxContainer/IniciarButton.grab_focus()




func _on_IniciarButton_pressed():
	get_tree().change_scene("res://scenes/mundo.tscn")


func _on_SalirButton_pressed():
	get_tree().quit()
