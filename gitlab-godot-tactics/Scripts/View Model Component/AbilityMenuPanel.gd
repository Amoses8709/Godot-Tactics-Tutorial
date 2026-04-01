extends LayoutAnchor
class_name AbilityMenuPanel

@export var anchorList:Array[PanelAnchor] = []

func SetPosition(anchorName:String, animated:bool):
	var anchor = GetAnchor(anchorName)
	await ToAnchorPosition(anchor,animated)

func GetAnchor(anchorName:String):
	for anchor in self.anchorList:
		if anchor.anchorName ==anchorName:
			return anchor
	return null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
