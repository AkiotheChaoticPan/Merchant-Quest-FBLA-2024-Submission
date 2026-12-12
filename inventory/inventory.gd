extends Resource

class_name Inv

signal update

@export var slots: Array[InvSlot]

# if the first slot is open, add new item to the slot
# if it is not, move over to the next empty slot
# if the a full slot matches the item you are adding, add it to the slot
# otherwise move over to the next empty slot, and set the 
# new item to the slot and it repeats
func insert(item : InvItem):
	# if there is a pre-existing slot
	var itemSlot = slots.filter(func(slot): return slot.item == item)
	if !itemSlot.is_empty():
		itemSlot[0].amt += 1
	else:
		# if there is an empty slot
		var empSlots = slots.filter(func(slot): return slot.item == null)
		if !empSlots.is_empty():
			empSlots[0].item = item
			empSlots[0].amt = 1
	update.emit() # updates slot UI
