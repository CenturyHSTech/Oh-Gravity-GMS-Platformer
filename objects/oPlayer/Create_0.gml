/// @description Insert description here
// You can write your code in this editor

hsp = 0;
vsp = 0;
walksp = 4;
jumpsp = 9;
grv = -0.3;
g_direction = [grv, 0];
key_left = false;
key_right = false;
key_jump = false;

// Variables for determining if we just landed on a wall 
// To allow for 1 time occurrence of a smoke cloud each time
prev_vsp = vsp;
just_landed = false;