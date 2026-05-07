extends Area2D

# 子弹飞行速度
@export var speed: float = 800.0

# 👇 提前加载你做好的爆炸特效场景
const ExplosionScene = preload("res://explosion.tscn")

func _ready() -> void:
	# 自动启动“碰撞雷达”
	self.body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	# 沿着X轴高速飞行
	position += transform.x * speed * delta

func _on_body_entered(body: Node2D) -> void:
	# 判定对方是否有 enemies 狗牌
	if body.is_in_group("enemies"):
		
		# 👇 1. 在丧尸的位置生成爆炸特效
		if ExplosionScene != null:
			var explosion = ExplosionScene.instantiate()
			explosion.global_position = body.global_position
			# 把它加到主节点下，防止随着丧尸被删而消失
			get_tree().root.add_child(explosion)
		
		# 2. 击杀丧尸
		body.queue_free() 
		
		# 3. 寻找主角并发放赏金
		var player = get_node_or_null("/root/MainMap/Player")
		if player != null and player.has_method("add_score"):
			player.add_score(100)
			
		# 4. 销毁子弹
		queue_free() 
		
	# 撞墙判定
	elif body.name == "TileMap" or body is TileMap or body is StaticBody2D:
		queue_free()
