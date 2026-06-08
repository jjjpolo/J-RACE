--Global var & functions

debug_messages=""
cars={}
maxcar_x=104
maxcar_y=8

car_spawn_y=0

--start counter in 200 to get cars created asap
speed_level=1

function obj_in_same_x(obj, obj_list)
   for obj_in_list in all(obj_list) do
         if obj_in_list.x == obj.x then
	         return true
         end
      --end
   end
   return false
end

function obj_is_close_to_obj_in_x(obj1, obj2, threshold)
   local dx = abs(obj1.x - obj2.x)
   return (dx <= threshold) 
end

function obj_is_close_to_obj_in_y(obj1, obj2, threshold)
   local dy = abs(obj1.y - obj2.y)
   return (dy <= threshold)
end

function obj_is_close_to_obj(obj1, obj2, threshold)
   local dx = abs(obj1.x - obj2.x)
   local dy = abs(obj1.y - obj2.y)
   return (dx <= threshold) and (dy <= threshold)
end

function pick_safe_lane_x(target_obj, obj_list, x_positions, max_tries)
 local tries = 0

 while tries < max_tries do
	local candidate_x = x_positions[flr(rnd(#x_positions))+1]
	local blocked = false

	for other_obj in all(obj_list) do
	 if other_obj != target_obj and other_obj.x == candidate_x then
		if obj_is_close_to_obj_in_y(target_obj, other_obj, dy_threshold_car_spawn) then
		 blocked = true
		 break
		end
	 end
	end

	if not blocked then
	 return candidate_x
	end

	tries += 1
 end

 -- fallback after max tries
 return x_positions[flr(rnd(#x_positions))+1]
end

function print_stats()
	print(maincar.speed)
	print(maincar.x)
	print(maincar.y)
	print(cars[1].speed)
	print(debug_messages)
end
