extends Node2D

@export var enemy_scene: PackedScene

func _on_timer_timeout() -> void:
	# 1. 实例化并生成敌人
	var enemy = enemy_scene.instantiate()
	
	# 将范围缩小到 -10 到 10（几乎就是原地生成），彻底杜绝越界
	var random_offset = Vector2(randf_range(-10, 10), randf_range(-10, 10))
	
	enemy.global_position = global_position + random_offset
	get_parent().add_child(enemy)

	# 2. ======= 核心：深渊模式动态难度 =======
	# 找到玩家节点
	var player = get_node_or_null("../Player")
	if player != null:
		# 获取玩家身上的当前分数
		var current_score = player.score
		
		# 将分数除以 100，得出真正的“击杀数量”
		var kills = current_score / 100.0
		
		# 【动态难度公式】：
		# 基础时间是 2.0 秒。每击杀 1 只，时间缩短 0.05 秒。极限最快到 0.4 秒。
		var new_wait_time = max(0.4, 2.0 - (kills * 0.05))
		
		# 更新计时器的等待时间
		$Timer.wait_time = new_wait_time
		
		# 打印出来，你可以按 F12 (或者看 Godot 底部控制台) 看看时间是不是真的在缩短
		print("当前分数: ", current_score, " | 刷怪间隔已被压缩至: ", new_wait_time, " 秒")
