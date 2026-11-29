extends Node

#Pathfinding
var target_pos=Vector3(0,0,0)
signal update_target(selected_color,selected_number)
var navigation_block_list=[]

#Player Inspect
signal clicked(color,number)
var focused:Node3D
var show_health:bool
var show_name_tag=false

#Check if base is attcked
var attack_on_base=false

#Build or play mode
var current_tool=0

#Follow Mouse
var drag_pos:Vector3
var dragging=false

# So red players can find it
var base:Vector3

#Adding Persons
signal add_player(pos)
signal add_enemy(pos)

# For finding the closest enemy
var red_coords=[]

#currently useless
var camera_position:Vector3
var navigation_list=[]
var build_spots:=[]

#Containment Settings
var containment_size:int=5
var containment=true
var show_containment=true

#How many players
var player_number=2
var enemy_number=0
var MAX_PLAYERS=30
var MAX_ENEMYS=40
var OVERALL_PLAYERS=70

# Points for building
var score=100

# More Info
var explanations=false

# Buildings
var fences=[]
var catapults=[]
var spawners=[]
var towers=[]
signal build_destroyed(pos,type)
var delete_mode=""
signal fence_built(position:Vector3)
var build_mode=0
var object_under_mouse
var mouse_position:=Vector3.ZERO

#Cheats
var developer_mode=false

#Enemy Buildings
var spawner_positions=[]
var visible_spawners=[]

#Round Infos
var enemys_spawned=0
var enemys_to_spawn=10
var max_player_count=10
var round_number=0
var max_spawner_count=3
var spawn_time=[10,15]
var spawner_time=[15,20]
var player_spawn_time=[1,2]
var loose=false


func _ready() -> void:
	
	for x in range(0,280):
		build_spots.append([])
		for z in range(-90,91):
			build_spots[x].append(false)
			
func _process(delta: float) -> void:
	pass
	#print(len(visible_spawners))
	#print(visible_spawners)
func restart():
	target_pos=Vector3.ZERO
	current_tool=0
	show_health=false
	focused=null
	attack_on_base=false
	dragging=false
	red_coords=[]
	show_name_tag=false
	containment_size=5
	containment=true
	score=100
	enemys_spawned=0
	spawner_positions=[]
	visible_spawners=[]
	round_number=0
	enemys_spawned=0
	enemys_to_spawn=10
	max_player_count=10
	max_spawner_count=3
	loose=false
	build_spots.clear()
	for x in range(0,280):
		build_spots.append([])
		for z in range(-90,91):
			build_spots[x].append(false)
