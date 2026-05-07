extends CPUParticles2D

func _ready() -> void:
	# 1. 开启粒子发射（触发画面特效）
	emitting = true
	
	# 2. 播放爆炸音效（触发声音特效）
	# ⚠️ 确保你的节点树里有一个叫 BoomSound 的 AudioStreamPlayer
	$BoomSound.play()
	
	# 3. 设置一个 0.5 秒的倒计时，让子弹飞一会（等待音效和粒子播放完毕）
	await get_tree().create_timer(0.5).timeout
	
	# 4. 彻底销毁这个特效节点，释放系统内存
	queue_free()
