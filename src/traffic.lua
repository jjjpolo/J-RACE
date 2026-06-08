--traffic logic

cars={}
maxcar_x=104
maxcar_y=8

car_spawn_y=0
dy_threshold_car_spawn=90

traffic_x_positions=
{105,81,32,8,56,9,80,33,104,57}
 
traffic_car_ptr=1
max_traffic=5

max_delay_movetraffic=5
move_traffic_delay_counter=0

spawn_traffic_delay_counter=149
max_car_spawn_delay=150

function create_traffic()
	for i=1,max_traffic do
  add(cars, new_car())
 end
end

function new_car(spawn_speed)
 local _spawn_speed=spawn_speed or 1
 local _new_car={
  sprite=3,
	x=traffic_x_positions[flr(rnd(#traffic_x_positions))+1],
  y=car_spawn_y,
  weight=2,
  height=2,
  flip_x=true,
  flip_y=true,
  speed=_spawn_speed,
  visible=false
 }

 _new_car.x = pick_safe_lane_x(_new_car, cars, traffic_x_positions, 5)
	return _new_car   
end

function spawn_traffic()
 spawn_traffic_delay_counter += 1

 if spawn_traffic_delay_counter > max_car_spawn_delay then
  spawn_traffic_delay_counter = 0

  cars[traffic_car_ptr].visible=true

  traffic_car_ptr+=1 --postincrement

		--every time all cars are
		--processed, increment speed
  if traffic_car_ptr > max_traffic then
   traffic_car_ptr=1 --ptr restart
   
   speed_level+=1
   for car in all(cars) do
				car.speed=speed_level   
   end
  end
 end
end

--traffic delay-controlled
function move_traffic()
	move_traffic_delay_counter+=1	
	
	if move_traffic_delay_counter > max_delay_movetraffic then
		move_traffic_delay_counter=0
		
		for car in all(cars) do
			
			if car.visible then
				car.y+=1*car.speed
				
				if car.y>120 then --when car goes out of screen
					car.y = car_spawn_y
					car.x = pick_safe_lane_x(car, cars, traffic_x_positions, 5)
				end
			end
		end
	end
end


function draw_traffic()
	for car in all(cars) do
		if car.visible then
			spr(car.sprite,
				car.x,
				car.y,
				car.weight,
				car.height,
				car.flip_x,
				car.flip_y) 
		end
	end
end