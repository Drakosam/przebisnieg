extends Panel

signal show_pop_up_menu()
var mana_system:ManaSystem

@onready var mana_value = $HBoxContainer/ManaValue

func _on_show_pop_up_menu_pressed() -> void:
	emit_signal("show_pop_up_menu")

func set_mana_system(in_system:ManaSystem):
	self.mana_system = in_system
	self.mana_system.connect("update_mana_level", update_mana_level)

func update_mana_level():
	mana_value.text = str(mana_system.mana_level)
	
	
