@tool
extends EditorPlugin

var image_loader_ora: ImageLoaderORA


func _enter_tree() -> void:
	image_loader_ora = ImageLoaderORA.new()
	image_loader_ora.add_format_loader()


func _exit_tree() -> void:
	image_loader_ora.remove_format_loader()
