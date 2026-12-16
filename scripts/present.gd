extends Area2D

signal powerup

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		powerup.emit()
		self.queue_free()
