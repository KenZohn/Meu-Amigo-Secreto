extends Control


func _ready() -> void:
	$MessageLayer.add_child(UiManager.message_bubble)
	$MessageLayer.add_child(UiManager.confirmation_dialog)
	
	Transition.change_screen(load(Scene.START_MENU))


# Gambiarra para resolver problema de colar que só cola o texto copiado atual na segunda colada
var clipboard_timer := 0.0

func _process(delta: float) -> void:
	clipboard_timer += delta
	
	if clipboard_timer >= 0.2:
		DisplayServer.clipboard_get()
		clipboard_timer = 0.0
