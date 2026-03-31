// Get Inputs
key_left = keyboard_check(vk_left);
key_right = keyboard_check(vk_right);
key_jump = keyboard_check_pressed(vk_space);

// Get Horizontal & Vertical Gravity
h_grv = g_direction[0];
v_grv = g_direction[1];

//Calculate Movement
if (g_direction == oGameController.grv_direction.down || g_direction == oGameController.grv_direction.up) {
	var _move = key_right - key_left;
	hsp = _move * walksp;
}
// Apply gravity
vsp = vsp + v_grv;

// Jump
if (place_meeting(x,y+1,oWall)) && (key_jump)
{
    vsp = -jumpsp;
	
	// create a little explosion
	effect_create_layer("Instances", ef_star, x+sprite_width/2, y+sprite_height/2, 1, c_aqua);
}



// Horizontal Collision
if (place_meeting(x+hsp,y,oWall))
{
    while (!place_meeting(x+sign(hsp),y,oWall))
    {
        x = x + sign(hsp);
    }
    hsp = 0;
}

x = x + hsp;
if (hsp < 0) {
	image_xscale = -1;
}
else {
	image_xscale = 1;
}

// Vertical Collision
if (place_meeting(x,y+vsp,oWall))
{
	// As long as we are at least 1 pixel away from a wall...
    while (!place_meeting(x,y+sign(vsp),oWall))
    {
		effect_create_layer("Instances", ef_smoke, x+sprite_width/2, y+sprite_height, 1, c_aqua);
		// Move down by 1 pixel
        y = y + sign(vsp);
    }
	
	// add a dust cloud if it was moving but now is not 
	if (just_landed && prev_vsp > 0) {
		effect_create_layer("Instances", ef_smoke, x+sprite_width/2, y+sprite_height, 1, c_aqua);
		just_landed = false;
	}
	else {
		just_landed = true;
	}
	
	// Stop the vertical movement now that we are within 1 pixel
    vsp = 0;
}
y = y + vsp;

// Now that we're almost done, let's set the previous vsp to vsp
prev_vsp = vsp;