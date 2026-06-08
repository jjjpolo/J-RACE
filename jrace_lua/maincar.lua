--main car

function create_main_car()
	maincar={sprite=1,
			x=63, 
			y=100,
			weight=2,
			height=2,
			flip_x=false,
			flip_y=false, 
			speed=1,
			visible=true
			}
end


function sense_movements()
 if btn(➡️) then
		maincar.speed=1
		move_x(maincar)
	end
	if btn(⬅️) then
		maincar.speed=-1
		move_x(maincar)
	end
end

function move_x(obj)
	if btn(❎) then 
		obj.speed*=2
	else
		obj.speed*=1	
	end

	obj.x+=1*obj.speed

	if obj.x>=104 then
		obj.x=104	
	end
	if obj.x<=7 then 
		obj.x=7	
	end
end

function draw_maincar()
 spr(
  maincar.sprite,
  maincar.x,
  maincar.y,
  maincar.weight,
  maincar.height,
  maincar.flip_x,
  maincar.flip_y
 )
end
