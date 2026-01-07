extends Node
class_name ManaSystem

signal update_mana_level()

var mana_level:int = 0

func change_mana_level(dif:int):
	mana_level += dif
	emit_signal("update_mana_level")
