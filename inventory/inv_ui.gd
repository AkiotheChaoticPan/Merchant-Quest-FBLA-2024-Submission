extends Control

@onready var inv : Inv = preload("res://inventory/player_inventory.tres")
@onready var slots : Array = $NinePatchRect/GridContainer.get_children()

func _ready():
	# when update signal is emitted, call update_slots()
	inv.update.connect(update_slots) 
	update_slots()

# calls slots + update function and updates the slot to what
# inventory item is in the specific slot
# checks each slot and updates based on if it is filled
func update_slots():
	for i in range(min(inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])
