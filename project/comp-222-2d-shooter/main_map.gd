extends Node2D

var score: int = 0

# 这是一个给 UI 准备的变量，用来获取你创建的文本标签
@onready var score_label = $UI/ScoreLabel

# 当敌人死亡时，会被调用的加分函数
func add_score() -> void:
	score += 1
	# 把数字转换成文本，并更新到屏幕上
	if score_label != null:
		score_label.text = "SCORE: " + str(score)

# 👇 这是新加入的按钮点击函数
func _on_button_pressed() -> void:
	# 1. 解除游戏暂停状态（这一步极其重要，否则重新开始后画面依然是冻结的）
	get_tree().paused = false
	
	# 2. 重新加载当前场景，一切从头开始
	get_tree().reload_current_scene()
