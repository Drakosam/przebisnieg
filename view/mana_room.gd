extends Panel
var mana_system:ManaSystem

@onready var progras_bar = $VBoxContainer/HBoxContainer/ProgressBar

func act():
	progras_bar.value += progras_bar.step;
	
	if progras_bar.value >= progras_bar.max_value:
		progras_bar.value -= progras_bar.max_value
		self.mana_system.change_mana_level(1)

func set_mana_system(in_system):
	mana_system = in_system
