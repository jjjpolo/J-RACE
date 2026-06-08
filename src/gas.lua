--gas logic
gas_spawn_y=0

gasses={}
max_gas=4

spawn_delay_counter=99
max_gas_spawn_delay=400

move_gas_delay_counter=6
max_move_gas_delay=7
gas_ptr=1

gas_x_position={24,48,71,95}

function create_gasses()
 for i=1, max_gas do
 	add(gasses, new_gas())
 end 
end

function new_gas(spawn_speed)
_spawn_speed = spawn_speed or speed_level
    
local _new_gas = {
  sprite = 16,
  x=gas_x_position[flr(rnd(#gas_x_position)) + 1],
  y=gas_spawn_y,
  weight=1,
  height=1,
  flip_x=false,
  flip_y=false,
  speed = _spawn_speed,
  visible = false
 }

 _new_gas.x = pick_safe_lane_x(_new_gas, gasses, gas_x_position, 5)
 return _new_gas
end

function spawn_gas()
 spawn_delay_counter += 1

 if spawn_delay_counter > max_gas_spawn_delay then
  spawn_delay_counter = 0

  gasses[gas_ptr].visible=true

  gas_ptr+=1 --postincrement

		--every time all gases are
		--processed, increment speed
  if gas_ptr > max_gas then
   gas_ptr=1 --ptr restart
   
   --speed_level+=1
   --cars logic is already incrementing speed
  for gas in all(gasses) do
	 	gas.speed=speed_level   
  end
   
  end
 end
end

function move_gas()
move_gas_delay_counter+=1	
	
	if move_gas_delay_counter > max_move_gas_delay then
		move_gas_delay_counter=0
		
		for gas in all(gasses) do
			
			if gas.visible then
				gas.y+=1*gas.speed
				
				if gas.y>120 then
					gas.y = gas_spawn_y
                    gas.x = pick_safe_lane_x(gas, gasses, gas_x_position, 5)
				end
			end
		end
	end
end


function draw_gas()
    for gas in all(gasses) do
        if gas.visible then
            spr(
            gas.sprite,
            gas.x,
            gas.y,
            gas.weight,
            gas.height,
            gas.flip_x,
            gas.flip_y)
        end
    end
end