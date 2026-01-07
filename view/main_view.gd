extends Panel

func  act():
	for c in get_children():
		c.act()
		
func  set_mana_system(in_system):
	$ManaRoom.set_mana_system(in_system)
