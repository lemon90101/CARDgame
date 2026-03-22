extends Node

var MONEY: int = 0:
	set(value):
		MONEY = value
		emit_signal("score_changed", MONEY)

signal score_changed(new_score)


signal value_changed(new_value)

var VALUE := 0:
	set(v):
		VALUE = v
		value_changed.emit(VALUE)



var CARDS = {
	"common": ["CARD1", "CARD2"],
	"rare": ["CARD3", "CARD4"]
}

var RARITIES_REQUIRING_CONFIRMATION = ["rare"]

func get_rarity(card_name: String) -> String:
	for rarity in CARDS.keys():
		if card_name in CARDS[rarity]:
			return rarity
	return "unknown"
