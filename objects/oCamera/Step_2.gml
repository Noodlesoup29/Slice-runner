/// @description Insert description here
// You can write your code in this editor


#macro view view_camera[0]

camera_set_view_size(view,view_width,view_height)
	
var _x = xCoor;
var _y = yCoor;

xCoor = 0;
yCoor = 0;
	
var cur_x = camera_get_view_x(view);
var cur_y = camera_get_view_y(view);
	
var _spd = 0.2;
	
camera_set_view_pos(view,
lerp(cur_x,_x,_spd),
lerp(cur_y,_y,_spd)
);
	







