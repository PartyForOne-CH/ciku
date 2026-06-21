extends Control

@onready var word_label = $MarginContainer/HBoxContainer/WordLabel
@onready var meaning_label = $MarginContainer/HBoxContainer/MeaningLabel
@onready var wordnumber_label = $MarginContainer/HBoxContainer/WordNumber
@onready var random_button = $RandomButton
@onready var meaning_button = $MeaningButton
@onready var reselect_button = $ReselectButton
@onready var comfirm_button = $ComfirmButton
#选项组
@onready var group = ButtonGroup.new()
@onready var options1 = $MarginContainer/HBoxContainer/Node2D/Options1
@onready var options2 = $MarginContainer/HBoxContainer/Node2D/Options2
@onready var options3 = $MarginContainer/HBoxContainer/Node2D/Options3
@onready var options4 = $MarginContainer/HBoxContainer/Node2D/Options4
var options_array :Array
var option_bank: Array = []
var data:Dictionary = Global.data
var word_num = Global.word_num
var word_list = Global.word_list
var word_copy: Array = []
var word_remain: Array = []

func _ready():
	options1.button_group = group
	options2.button_group = group
	options3.button_group = group
	options4.button_group = group
	options_array =group.get_buttons()
	word_remain_reset()
	random_button.pressed.connect(_on_random_pressed)
	meaning_button.pressed.connect(_on_meaning_pressed)
	comfirm_button.pressed.connect(_option_proofreading)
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
	#重新添加选项库
	for option in Global.word_list_original:
		option_bank.append(option)	
	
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
	_on_option_text(meaning_label.text)
	word_remain.remove_at(random_index) #tip
	_word_left_update()
	
func _on_option_text(aim_text):	
	_on_option_reset()
	var option_random_index = randi() % group.get_buttons().size()
	options_array[option_random_index].text = aim_text
	for i in range(len(options_array)):#补充错误选项
		if i == option_random_index:
			pass
		else:
			options_array[i].text =data[option_bank[randi() % option_bank.size()]]['meaning']
func _on_option_reset():	
	for i in range(len(options_array)):#重置选项文字
		options_array[i].text = ''
		options_array[i].button_pressed = false
		options_array[i].remove_theme_color_override("font_color")
		options_array[i].remove_theme_color_override("font_pressed_color")
	
func _on_meaning_pressed():
	if not meaning_label.visible:
		meaning_label.visible = true
	else:
		meaning_label.visible = false

func _option_proofreading():
	var selected_option = group.get_pressed_button()
	if not selected_option:
		return
	selected_option.focus_mode = Control.FOCUS_NONE
	var color = Color.GREEN if selected_option.text == meaning_label.text else Color.RED
	selected_option.add_theme_color_override("font_pressed_color", color)
	selected_option.add_theme_color_override("font_color", color)

func _word_left_update():
	#print(word_remain)
	wordnumber_label.text = '剩余数量'+str(len(word_remain))
	
func return_to_persetting()->void:
	get_tree().change_scene_to_file("res://per_setting.tscn")
