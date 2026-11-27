extends RayCast3D

@onready var chair = $"../square"

func _physics_process(_delta):
	if is_colliding():
		var collider = get_collider()
		
