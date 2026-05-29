extends Control

@onready var word_label = $MarginContainer/HBoxContainer/WordLabel
@onready var meaning_label = $MarginContainer/HBoxContainer/MeaningLabel
@onready var wordnumber_label = $MarginContainer/HBoxContainer/WordNumber
@onready var random_button = $RandomButton
@onready var meaning_button = $MeaningButton
@onready var reselect_button = $ReselectButton
var data:Dictionary = Global.data
var word_num = Global.word_num
var word_list = Global.word_list
var word_copy: Array = []
var word_remain: Array = []

func _ready():
	word_remain_reset()
	random_button.pressed.connect(_on_random_pressed)
	meaning_button.pressed.connect(_on_meaning_pressed)
	reselect_button.pressed.connect(return_to_persetting)

func word_remain_reset():
	for word in word_list:
		word_copy.append(word)
	#for i in range(len(word_list)):
		#print(data[word_list[i]]['no'])
	for i in range(word_num):
		var random_index = randi() % word_copy.size()
		word_remain.append(word_copy[random_index])
		word_copy.remove_at(random_index)
	_word_left_update()

func _on_random_pressed():
	#print(word_list)
	meaning_label.visible = false
	if word_remain.is_empty():
		word_label.text = "词库重新加载"
		word_remain_reset()
		return
	
	var random_index = randi() % word_remain.size()
	word_label.text = word_remain[random_index]
	#print(data)
	meaning_label.text = data[word_remain[random_index]]['meaning']
	word_remain.remove_at(random_index)
	_word_left_update()
	
func _on_meaning_pressed():
	if not meaning_label.visible:
		meaning_label.visible = true
	else:
		meaning_label.visible = false
		
func _word_left_update():
	#print(word_remain)
	wordnumber_label.text = '剩余数量'+str(len(word_remain))
	
func return_to_persetting()->void:
	get_tree().change_scene_to_file("res://per_setting.tscn")
