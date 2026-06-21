extends Control
@onready var confirm_button = $ConfirmButton
@onready var category_edit: OptionButton = $SettingListContainer/CategorySetting/CategoryType
@onready var word_num_edit = $SettingListContainer/NumSettingContainer/Num
@onready var start_index_edit = $SettingListContainer/RangeSetting/StartIndex
@onready var end_index_edit = $SettingListContainer/RangeSetting/EndIndex
var category: String
var start_index :int
var end_index :int
# Called when the node enters the scene tree for the first time.
func _ready():
	confirm_button.pressed.connect(_word_setting)
	confirm_button.pressed.connect(load_word_lib)
	confirm_button.pressed.connect(change_scene)
	
func _process(delta: float) -> void:
	if start_index_edit.value >= end_index_edit.value:
		confirm_button.disabled = true
	elif word_num_edit.value > end_index_edit.value - start_index_edit.value+1:
		confirm_button.disabled = true
	else:
		confirm_button.disabled = false
		
func load_word_lib():
	# 读取 JSON 文件
	var file = FileAccess.open("res://wordbank.json", FileAccess.READ)
	var data_all :Dictionary
	if file:
		var content = file.get_as_text()
		data_all = JSON.parse_string(content)
		Global.data = data_all[category]
		print(type_string(typeof((Global.data))))
		Global.word_list_original = Global.data.keys()
		Global.word_list = Global.word_list_original.slice(start_index,end_index)
		file.close()
	else:
		print("无法加载词库文件")

func change_scene()->void:
	get_tree().change_scene_to_file("res://Main.tscn")

func _word_setting()->void:
	category = category_edit.text
	Global.category = category
	start_index = start_index_edit.value-1
	end_index = end_index_edit.value
	Global.word_num = word_num_edit.value
