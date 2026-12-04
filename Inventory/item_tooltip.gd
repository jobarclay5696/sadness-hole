extends PanelContainer
class_name ItemTooltip

@export var NameLabel: Label
@export var DescriptionLabel: Label
@export var ValueLabel: Label

func setup(data: ItemData) -> void:
	NameLabel.text = data.ItemName
	DescriptionLabel.text = data.Description
	ValueLabel.text = "$" + str(data.Value)
