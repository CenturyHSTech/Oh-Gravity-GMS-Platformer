/// @description Let's have fun with gravity
grv = 0.3;
grv_direction = {
	up: [0, -grv],
	down: [0, grv],
	left: [-grv, 0],
	right: [grv, 0]
}
oPlayer.g_direction = oGameController.grv_direction.down;