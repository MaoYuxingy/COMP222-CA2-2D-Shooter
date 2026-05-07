extends Camera2D

# 震动的强度和衰减速度
var shake_strength: float = 0.0
var shake_fade: float = 5.0

# 这是一个公开的函数，用来“触发”震动
func apply_shake(strength: float):
	shake_strength = strength

func _process(delta: float):
	if shake_strength > 0:
		# 让震动强度随时间迅速衰减归零
		shake_strength = lerpf(shake_strength, 0.0, shake_fade * delta)
		# 让摄像机的偏移量在一个随机范围内疯狂跳动
		offset = Vector2(randf_range(-shake_strength, shake_strength), randf_range(-shake_strength, shake_strength))
	else:
		# 震动结束，镜头归位
		offset = Vector2.ZERO
