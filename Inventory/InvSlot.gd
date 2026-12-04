extends Control
class_name InvSlot

const TOOLTIP_SCENE : PackedScene = preload("res://Inventory/item_tooltip.tscn")

@export var IconSlot : TextureRect

var InvSlotID : int = -1
var SlotFilled : bool = false

var SlotData : ItemData

func FillSlot(data : ItemData):
	SlotData = data
	SlotFilled = true
	IconSlot.texture = data.Icon
	tooltip_text = data.ItemName 

func _make_custom_tooltip(_for_text : String) -> Object:
	if !SlotFilled or SlotData == null:
		return null
		
	var tooltip = TOOLTIP_SCENE.instantiate() as ItemTooltip
	tooltip.setup(SlotData) 
	return tooltip
