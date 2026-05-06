extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_field_score_changed(s1: Variant, s2: Variant) -> void:
	$Score1.text = str(s1)
	$Score2.text = str(s2)
