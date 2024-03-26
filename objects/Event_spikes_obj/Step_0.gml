/// @description Insert description here
// You can write your code in this editor

x -= global.globalSpeed;

if x - global.globalSpeed < -512 {
x = ogX;	
}

if global.eventActive {
	if y > Floor_obj.bbox_top {
		y = lerp(Floor_obj.bbox_top,y,0.05);	
	}
} else {
	if y + 5 < Floor_obj.bbox_bottom {
		y = lerp(y,Floor_obj.bbox_bottom,0.05);	
	} else {
		instance_destroy();	
	}
}






















