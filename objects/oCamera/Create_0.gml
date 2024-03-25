/// @description Insert description here
// You can write your code in this editor


view_width = 512;
view_height = 288;

window_scale = 2;

xCoor = 0;
yCoor = 0;

window_set_size(view_width * window_scale, view_height * window_scale);
window_center();

surface_resize(application_surface,view_width * window_scale, view_height * window_scale);

shake = false;

beginShake = function(argument0,argument1) {

	shake = argument0;
	shakeNum = argument1;

}

















