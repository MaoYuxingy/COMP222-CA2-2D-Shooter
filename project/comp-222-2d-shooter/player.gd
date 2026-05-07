extends CharacterBody2D

# Movement speed
@export var speed: float = 300.0

# Bullet scene reference
@export var bullet_scene: PackedScene 

# Player stats
var health: int = 100
var score: int = 0

# 战术弹药系统
var max_ammo: int = 30
var current_ammo: int = 30
var is_reloading: bool = false

# 使用 @onready 提前安全地获取所有 UI 节点，避免重复寻找
@onready var ammo_label = get_node_or_null("../UI/AmmoLabel")
@onready var score_label = get_node_or_null("../UI/ScoreLabel")
@onready var health_bar = get_node_or_null("../UIManager/HealthBar")

func _ready() -> void:
	# 游戏刚开始时，立刻刷新一次弹药 UI
	update_ammo_ui()

func _physics_process(delta: float) -> void:
	# Move player
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_dir * speed
	move_and_slide()

	# Face mouse pointer
	look_at(get_global_mouse_position())

func _input(event: InputEvent) -> void:
	# Shoot on left click
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			shoot()
			
	# Reload on 'R' key
	if event is InputEventKey:
		if event.keycode == KEY_R and event.pressed and not is_reloading and current_ammo < max_ammo:
			reload()

func shoot() -> void:
	if is_reloading:
		return
		
	if current_ammo <= 0:
		print("Out of ammo! Press R to reload.")
		# 没子弹时按左键，UI 提示需要换弹
		if ammo_label != null:
			ammo_label.text = "PRESS 'R' TO RELOAD"
		return

	if bullet_scene == null:
		return
		
	# 扣除子弹并立即更新 UI
	current_ammo -= 1
	update_ammo_ui()
		
	# Create bullet instance
	var bullet = bullet_scene.instantiate()
	get_tree().root.add_child(bullet)
	
	bullet.global_position = global_position
	bullet.rotation = rotation
	
	if has_node("Camera2D"):
		$Camera2D.apply_shake(5.0) 

func reload() -> void:
	is_reloading = true
	
	# 换弹期间，UI 显示 RELOADING...
	if ammo_label != null:
		ammo_label.text = "RELOADING..."
	
	# 等待 1.5 秒
	await get_tree().create_timer(1.5).timeout
	
	# 补满子弹，解除换弹状态，更新 UI
	current_ammo = max_ammo
	is_reloading = false
	update_ammo_ui()

func take_damage(amount: int) -> void:
	health -= amount
	if health_bar != null:
		health_bar.value = health
		
	if has_node("Camera2D"):
		$Camera2D.apply_shake(20.0) 
		
	if health <= 0:
		die()

func die() -> void:
	# 👇 修改了这里：死亡后显示 Game Over 面板并暂停游戏
	var game_over_panel = get_parent().get_node_or_null("UI/GameOverPanel")
	if game_over_panel != null:
		game_over_panel.show()
	
	# 暂停整个游戏（丧尸、子弹、玩家移动全都会冻结）
	get_tree().paused = true

func add_score(points: int) -> void:
	score += points
	if score_label != null:
		score_label.text = "SCORE: " + str(score)

func update_ammo_ui() -> void:
	if ammo_label != null:
		ammo_label.text = "AMMO: " + str(current_ammo) + " / " + str(max_ammo)
	else:
		print("警告: 没找到 AmmoLabel。请确认路径 ../UI/AmmoLabel 是否正确！")
