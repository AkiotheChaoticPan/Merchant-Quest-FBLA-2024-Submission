extends Panel


@onready var itemVis : Sprite2D = $CenterContainer/Panel/ItemDisplay
@onready var amtText : Label = $CenterContainer/Panel/Label

func update(slot : InvSlot):
	if !slot.item:
		itemVis.visible = false
		amtText.visible = false
	else:
		itemVis.visible = true
		itemVis.texture = slot.item.texture
		if slot.amt > 1:
			amtText.visible = true
		amtText.text = str(slot.amt)
	
