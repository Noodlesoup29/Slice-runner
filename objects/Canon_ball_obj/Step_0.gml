/// @description Insert description here
// You can write your code in this editor

x -= (global.globalSpeed);

speed = lerp(speed,speedMax,0.05);

if bbox_right < -20{
	instance_destroy();	
	exit;
}

if directionOneTime and (follow != noone and instance_exists(follow)){
	if follow.image_xscale == 1 {
		direction = 180;
	}
	if follow.image_xscale == -1 {
		direction = 0;
	}
	directionOneTime = false;
}

if timer > 0 {
	
	if timer < 100 {
		if abs(angle_difference(chose_dir,direction)) < 45 {
			direction += angle_difference(chose_dir,direction) * 0.1;
		} else {
			timer = 0;
		}	
	} else {
			direction += angle_difference(chose_dir,direction) * 0.1;
	}
	
	if instance_exists(oPlayer) and oPlayer.currentState != playerState.death{
		chose_dir = point_direction(x,y,oPlayer.x,oPlayer.y);
	}
	timer--;
}

image_angle = direction;

if delete_ {
	image_alpha *= .90;

	if image_alpha <= 0 {
		instance_destroy();	
	}	
} else {
	
	if particleTimer > 0 {
		particleTimer--;	
	} else {
		
		for (var i = 0; i < 3; i++) {
		var myEft = instance_create_depth(x,y,depth,General_particle_eft);
		myEft.disperseDirectional(random_range(2,4),0.8,direction + 180 + random_range(-20,20), .8,10);
		myEft.image_xscale = 0.5;
		myEft.image_yscale = 0.5;
		}
		
		particleTimer = 3;
	}
	
}