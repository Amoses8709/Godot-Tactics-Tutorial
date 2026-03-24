extends Node
@export var childPanel: LayoutAnchor
@export var textLabel: Label
@export var animated: bool


# Called when the node enters the scene tree for the first time.
func _ready():
	for i in 9:
		for j in 9:
			textLabel.text = str("childAnchor: ", i, " parentAnchor: ", j)
			
			if(animated):
				await childPanel.MoveToAnchorPosition(i,j,Vector2.ZERO, .5)
				await get_tree().create_timer(.5).timeout
				
			else:				
				childPanel.SnapToAnchorPosition(i,j,Vector2.ZERO)
				await get_tree().create_timer(1).timeout

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
