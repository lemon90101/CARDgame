extends Control

func PICK() -> String:
	var rarity = Globals.CARDS.keys().pick_random()
	var card = Globals.CARDS[rarity].pick_random()
	return card

func BUY():
	if Globals.VALUE < 5:
		print("not enough money!")
		return

	Globals.VALUE -= 5

	var card = PICK()
	Inventory.add_card(card)
	print("You got:", card)

func _on_button_pressed() -> void:
	BUY()


func _on_goback_pressed() -> void:
	get_tree().change_scene_to_file("res://MAIN.tscn")

func SELL(card_name: String):
	if Inventory.remove_card(card_name):
		Globals.VALUE += 3
		print("Sold:", card_name)
	else:
		print("You don't own that card!")
