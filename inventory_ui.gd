extends Control

@onready var list = $ScrollContainer/VBoxContainer
@onready var confirm_popup = $ConfirmPopup
@onready var confirm_label = $ConfirmPopup/Label

var pending_sell_card := ""

func _ready():
	refresh()

func refresh():
	for child in list.get_children():
		child.queue_free()

	for card in Inventory.INVENTORY:
		var btn = Button.new()
		btn.text = card
		btn.pressed.connect(func():
			on_card_pressed(card)
		)

		btn.scale = Vector2(0, 1)

		list.add_child(btn)

		var tween = create_tween()
		tween.tween_property(btn, "scale:x", 1, 0.25).set_trans(Tween.TRANS_CUBIC)

func on_card_pressed(card_name: String):
	var rarity = Globals.get_rarity(card_name)

	if rarity in ["rare", "epic", "legendary"]:
		pending_sell_card = card_name
		confirm_label.text = "Are you sure you want to sell this %s card?" % rarity
		confirm_popup.popup_centered()
	else:
		sell_card(card_name)
		refresh()


func sell_card(card_name: String):
	if Inventory.remove_card(card_name):
		Globals.VALUE += 3


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://MAIN.tscn")



func _on_confirm_popup_confirmed() -> void:
	sell_card(pending_sell_card)
	refresh()
