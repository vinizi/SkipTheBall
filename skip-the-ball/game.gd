extends Node2D
@onready var score_label= $Score
@onready var canvas = $GameOverUI
@onready var ScoreFinal = $GameOverUI/Control/CenterContainer/TextureRect/VBoxContainer/ScoreFinal
var points = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func game_over():
	print("Entrou na func Game Over")
	canvas.visible = true 
	ScoreFinal.text = "Score: "+ str(points)
	
	get_tree().paused = true 
func add_points():
	print("Catou a estrela")
	points +=1
	score_label.text = "Score:"+ str(points)


func _on_button_pressed():
	get_tree().paused = false 
	get_tree().reload_current_scene()
	pass # Replace with function body.
