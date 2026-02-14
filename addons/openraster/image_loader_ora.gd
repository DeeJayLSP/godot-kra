@tool
extends Node

var image_loader_ora: ImageLoaderORA


func _enter_tree() -> void:
	image_loader_ora = ImageLoaderORA.new()
	image_loader_ora.add_format_loader()


func _exit_tree() -> void:
	image_loader_ora.remove_format_loader()


class ImageLoaderORA:
	extends ImageFormatLoaderExtension

	func _load_image(image: Image, fileaccess: FileAccess, flags: int, scale := 1.0) -> Error:
		var z := ZIPReader.new()
		var err := z.open(fileaccess.get_path())
		if err:
			return err

		var merged_image := z.read_file("mergedimage.png", false)
		if merged_image.is_empty():
			return ERR_FILE_NOT_FOUND

		return image.load_png_from_buffer(merged_image)


	func _get_recognized_extensions() -> PackedStringArray:
		return PackedStringArray(["kra", "ora"])
