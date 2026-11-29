extends Node

# from person for control areas
	#handle_collisions()
	
	#var in_area=false
	#var areas=check_area.get_overlapping_areas()
	#if color=="blue":
		#if areas !=[]:
			#in_area=true
		#if !in_area :
			#vision.set_collision_mask_value(6,false)
		#if clicked:
			#vision.set_collision_mask_value(9,false)	
			
#func make_collision_map():
	#highest_hits=[]
	#var last_colliding=false
	#var final_height=Vector3.ZERO
	#var last_collider
	#
	#for i in range(0,25):
		#collision_raycast.rotation.x=-PI/2*float(i)/50
		##print(rad_to_deg(collision_raycast.rotation.x))
		##print(last_colliding)
		#if collision_raycast.is_colliding():
			#last_collider=collision_raycast.get_collider()
			#last_colliding=true
			#final_height=collision_raycast.get_collision_point()
		#else:
			#if last_colliding:
				#break
		#await get_tree().physics_frame
		##await get_tree().create_timer(0.1).timeout
	##print(final_height)
	#var x_val=Vector3(position.x,0,position.z).distance_to(Vector3(final_height.x,0,final_height.z))
	##print(x_val)
	#highest_hit=Vector2(x_val,final_height.y)
	#
	#collision_raycast.add_exception(last_collider)
	#highest_hits.append(highest_hit)
	#
	#last_colliding=false
	#
	#for i in range(0,25):
		#collision_raycast.rotation.x=-PI/2*float(i)/50
		##print(rad_to_deg(collision_raycast.rotation.x))
		##print(last_colliding)
		#if collision_raycast.is_colliding():
			#last_collider=collision_raycast.get_collider()
			#last_colliding=true
			#final_height=collision_raycast.get_collision_point()
		#else:
			#if last_colliding:
				#break
		#await get_tree().physics_frame
		##await get_tree().create_timer(0.1).timeout
	##print(final_height)
	#x_val=Vector3(position.x,0,position.z).distance_to(Vector3(final_height.x,0,final_height.z))
	##print(x_val)
	#highest_hit=Vector2(x_val,final_height.y)
	#
	#collision_raycast.add_exception(last_collider)
	#highest_hits.append(highest_hit)
	#
	##print(highest_hits)
	#collision_raycast.clear_exceptions()
	##print(highest_hit)
	
	
	#old build stuff
				
				
			
				#
		#elif Global.build_mode==1:
			#
			##build_position_mesh.position=Vector3(floorf((get_mouse_raycast().position.x+0.5)),-0.4,floorf((get_mouse_raycast().position.z+0.5)))
			##build_position_mesh.position=Vector3(6*floorf((get_mouse_raycast().position.x+3)/6),-0.4,6*floorf((get_mouse_raycast().position.z+3)/6))
			#
			#
			##var catapult_pos=Vector3(6*floorf((pos.x+3)/6),0.5,6*floorf((pos.z+3)/6))
			#
			#
			#
			#if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
				#
				#
				#var placable=true
				#for c in Global.catapults:
					#if c.position==catapult_pos:
						#placable=false
				#if !get_mouse_raycast().collider.is_in_group("floor"):
					#placable=false
				#if Global.score <=9:
					#placable=false
					#score_label.add_theme_color_override("font_color", Color.RED)
					#await get_tree().create_timer(0.2).timeout
					#score_label.add_theme_color_override("font_color", Color.WHITE)
					#
				#for x in range(grid_pos.x-5,grid_pos.x+1):
					#for z in range(grid_pos.z-5,grid_pos.z+1):
						#if build_grid.get_cell_item(Vector3i(x,-1,z)) == build_grid.INVALID_CELL_ITEM:
							#placable=false
				#if check_players_in_area():
					#placable=false
					#
				#if placable:
					#
					##var grid_pos=Vector3i(int(catapult_pos.x+2),-1,int(catapult_pos.z+2))
					#for x in range(grid_pos.x-5,grid_pos.x+1):
						#for z in range(grid_pos.z-5,grid_pos.z+1):
							#build_grid.set_cell_item(Vector3i(x,-1,z),GridMap.INVALID_CELL_ITEM)
					#
	#
					#var ca=catapult.instantiate()
					#ca.position=catapult_pos
					#add_child(ca)
					#Global.catapults.append(ca)
					#
					##Global.fence_built.emit(fence_pos)
					#Global.score-=10
			#elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
				#mat.albedo_color=Color.from_hsv(0.0, 0.83, 0.86, 0.502)
				#Global.delete_mode="catapult"
			#if !Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT) and buildable:
				#mat.albedo_color=Color.from_hsv(0.57, 0.832, 0.857, 0.5)
				#Global.delete_mode=""
		#elif Global.build_mode==2:
			#
			#
			#
			#if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
				#
				#Global.delete_mode=""
				#
				#var placable=true
				#for t in Global.towers:
					#if t.position==tower_pos:
						#placable=false
				#if !get_mouse_raycast().collider.is_in_group("floor"):
					#placable=false
				#if Global.score <=4:
					#placable=false
					#score_label.add_theme_color_override("font_color", Color.RED)
					#await get_tree().create_timer(0.2).timeout
					#score_label.add_theme_color_override("font_color", Color.WHITE)
				#for x in range(grid_pos.x-7,grid_pos.x+1):
					#for z in range(grid_pos.z-7,grid_pos.z+1):
						#if build_grid.get_cell_item(Vector3i(x,-1,z)) == build_grid.INVALID_CELL_ITEM:
							#placable=false
				#if check_players_in_area():
					#placable=false
				#if placable:
					#
					##var grid_pos=Vector3i(int(tower_pos.x+3),-1,int(tower_pos.z+3))
					#for x in range(grid_pos.x-7,grid_pos.x+1):
						#for z in range(grid_pos.z-7,grid_pos.z+1):
							#build_grid.set_cell_item(Vector3i(x,-1,z),GridMap.INVALID_CELL_ITEM)
					#
					#var to=tower.instantiate()
					#add_child(to)
					#Global.towers.append(to)
					#to.position=tower_pos
					#Global.fence_built.emit(tower_pos)
					#Global.score-=5
			#elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
				#mat.albedo_color=Color.from_hsv(0.0, 0.83, 0.86, 0.502)
				#Global.delete_mode="tower"
			#if !Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT) and buildable:
				#mat.albedo_color=Color.from_hsv(0.57, 0.832, 0.857, 0.5)
				#Global.delete_mode=""
		#elif Global.build_mode==3:
		#
			#if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
				#
				#Global.delete_mode=""
				#
				#var placable=true
				#for t in Global.towers:
					#if t.position==spawner_pos:
						#placable=false
				#if !get_mouse_raycast().collider.is_in_group("floor"):
					#placable=false
				#if Global.score <=15:
					#placable=false
					#score_label.add_theme_color_override("font_color", Color.RED)
					#await get_tree().create_timer(0.2).timeout
					#score_label.add_theme_color_override("font_color", Color.WHITE)
				#for x in range(grid_pos.x-11,grid_pos.x+1):
					#for z in range(grid_pos.z-11,grid_pos.z+1):
						#if build_grid.get_cell_item(Vector3i(x,-1,z)) == build_grid.INVALID_CELL_ITEM:
							#placable=false
				#if check_players_in_area():
					#placable=false
				#if placable:
					#
					##var grid_pos=Vector3i(int(tower_pos.x+3),-1,int(tower_pos.z+3))
					#for x in range(grid_pos.x-11,grid_pos.x+1):
						#for z in range(grid_pos.z-11,grid_pos.z+1):
							#build_grid.set_cell_item(Vector3i(x,-1,z),GridMap.INVALID_CELL_ITEM)
					#
					#var spa=player_spawner.instantiate()
					#add_child(spa)
					#Global.spawners.append(spa)
					#spa.position=spawner_pos
					#
					#Global.score-=15
			#elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
				#mat.albedo_color=Color.from_hsv(0.0, 0.83, 0.86, 0.502)
				#Global.delete_mode="spawner"
			#if !Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT) and buildable:
				#mat.albedo_color=Color.from_hsv(0.57, 0.832, 0.857, 0.5)
				#Global.delete_mode=""
	
		
#Build checklist:
# button
# connect button
# turn button to pressed state
