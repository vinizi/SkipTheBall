extends  Area2D


func _on_body_entered(body: Node2D):
	if body.name == "player":
		reposicionar()
		get_parent().add_points()
func reposicionar():
	var x = randf_range(100, 650)
	var y = randf_range(300, 400)
	position = Vector2(x, y)
