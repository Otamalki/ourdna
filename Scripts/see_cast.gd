extends RayCast3D

@onready var txt = %txt

func _physics_process(_delta):
	txt.text = ""
	
	if is_colliding():
		var collider = get_collider()
		
		if collider is Actable:
			txt.text = "اضغط [E] للتفاعل"
			$txt/AnimationPlayer.play("show txt")
		else:
			$txt/AnimationPlayer.play("RESET")
