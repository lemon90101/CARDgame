extends Node

var INVENTORY: Array = []
func add_card(card_name: String):
	INVENTORY.append(card_name + "")

func remove_card(card_name: String) -> bool:
	var index := INVENTORY.find(card_name)
	if index != -1:
		INVENTORY.remove_at(index)
		return true
	return false

func count(card_name: String) -> int:
	return INVENTORY.count(card_name)
