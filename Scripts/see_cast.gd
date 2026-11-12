extends RayCast3D

@onready var txt = %txt

func _physics_process(_delta: float) -> void:
	txt.text = ""
	if is_colliding():
		txt = "اضغط [E] للتفاعل"
		$txt/AnimationPlayer.play("show txt")
	else:
		$txt/AnimationPlayer.play_backwards("show txt")
