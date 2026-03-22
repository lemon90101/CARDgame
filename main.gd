extends Node2D

@onready var money_label = $Label

func update_money(new_value):
	money_label.text = str(new_value)

func _ready() -> void:
	converting()
	Globals.value_changed.connect(update_money)
	update_money(Globals.VALUE)



func converting():
	if Globals.MONEY >= 100:
		var converted = Globals.MONEY / 10.0
		@warning_ignore("narrowing_conversion")
		Globals.MONEY = 0
		@warning_ignore("narrowing_conversion")
		Globals.VALUE += converted
		$Label.text = str(Globals.VALUE)


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://control.tscn")
