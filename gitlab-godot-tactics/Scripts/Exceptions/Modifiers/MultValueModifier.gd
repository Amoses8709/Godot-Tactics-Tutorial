extends ValueModifier
class_name MultValueModifier

var _toMultiplty:float

func _init(sortOrder:int, toMultiply:float):
	super(sortOrder)
	_toMultiplty = toMultiply
	
func Modify(fromValue:float, toValue:float)->float:
	return toValue * _toMultiplty
