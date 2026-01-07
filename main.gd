extends Node2D
@onready var pop_up_menu = $CanvasLayer/PopUpMenu
@onready var top_menu = $CanvasLayer/TopMenu
@onready var right_menu = $CanvasLayer/Control/RightMenu
@onready var main_view = $CanvasLayer/Control/MainView
@onready var cycle = $Timer
var mana_system:ManaSystem

func _ready() -> void:
	mana_system = ManaSystem.new()
	
	pop_up_menu.visible = true
	top_menu.visible = false
	right_menu.visible = false
	main_view.visible = false
	
	main_view.set_mana_system(mana_system)
	top_menu.set_mana_system(mana_system)

func _on_pop_up_menu_show_main_view() -> void:
	pop_up_menu.visible = false
	top_menu.visible = true
	right_menu.visible = true
	main_view.visible = true
	cycle.start(.2)
	
func _on_top_menu_show_pop_up_menu() -> void:
	pop_up_menu.visible = true
	top_menu.visible = false
	right_menu.visible = false
	main_view.visible = false
	cycle.stop()

func _on_timer_timeout() -> void:
	main_view.act()
