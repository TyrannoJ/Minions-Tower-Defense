extends Node3D

@export var enemy:PackedScene
@export var weapon:PackedScene
@onready var spawn_timer=$spawn_timer
@onready var damage_area=$area
@onready var health_bar=$Health_bar
@onready var anti_health_bar=$anti_health_bar
signal killed(pos,num)
var pos_number
var index_number
var health=2000
var start_health=2000
var min_wait_time=20
var max_wait_time=25
func _ready() -> void:
	damage_area.kill.connect(kill)
	damage_area.initialize(start_health)
func initialize(pos,num):
	pos_number=pos
	index_number=num
	
func _on_spawn_timer_timeout() -> void:
	spawn_timer.start(randf_range(min_wait_time,max_wait_time))
	spawn_enemys()
	#spawn_weapon()
func spawn_enemys():
	if Global.enemy_number<Global.MAX_ENEMYS:
		var enemy_number=randi_range(2,4)
		var spawn_location=Vector3(randf_range(position.x-20,position.x+20),2,randf_range(position.z-5,position.z+5))
		for i in range(0,enemy_number):
			spawn_location.x+=2
			Global.add_enemy.emit(spawn_location)
func _process(delta: float) -> void:
	#print(pos_number)
	health=damage_area.health
	#print(health)
	var sca:float=float(health/start_health)
	
	anti_health_bar.scale.x=1-sca
	health_bar.position.x=-(2-sca*2)
	health_bar.scale.x=sca
	anti_health_bar.position.x=sca*2
	if Input.is_action_just_pressed("test"):
		kill()
func spawn_weapon():
	var we=weapon.instantiate()
	add_child(we)
	we.position=Vector3(randf_range(-2,2),-2,randf_range(-2,2))
func kill():
	Global.score+=10
	
	killed.emit(index_number,position)
	queue_free()


func _on_visible_on_screen_notifier_3d_screen_entered() -> void:
	Global.visible_spawners[index_number]=true


func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	Global.visible_spawners[index_number]=false
	
func development():
	min_wait_time=1
	max_wait_time=2
