function _init()
 	create_main_car()
	create_traffic()
	create_gasses()
end

function _update()
	sense_movements()
	
	move_traffic()
	spawn_traffic()
	
	spawn_gas()
	move_gas()
end

function _draw()
	cls()
	map(1)
	draw_maincar()
	draw_traffic()
	draw_gas()
	print_stats()
end