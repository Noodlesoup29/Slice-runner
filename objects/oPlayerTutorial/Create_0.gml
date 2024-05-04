/// @description Insert description here
// You can write your code in this editor

GODMODE = false;

hSpeed = 0;
vSpeed = 0;
maxSpeed = 2;
grav = 0.2;
deathOneTimer = true;
shieldCount = 9999;
hit = false;
invince_frames = 0;
alphaChange = true;
changeHitStats = true;
myShield = noone;

dashCoolDown = 0;
dashX = 0;
dashDist = 125;
dashGraceTimer = 60;
fadeTimer = 0;
fadeGraceTimer = 0;
dashUISections = global.dashTimerMax / 3;
dashBool1 = false;
dashBool2 = false;

aerial = false;
valueReset = true;

currentState = playerState.walking;
canMove = false;

function CollisionsTutorial(){
	
if (place_meeting(x + hSpeed, y, Solid_obj)) {
	while(!place_meeting(x + sign(hSpeed), y, Solid_obj)){
		x += sign(hSpeed);
	}
	hSpeed = 0;
}

if (place_meeting(x, y + vSpeed, Solid_obj)) {
	while(place_meeting(x, y + sign(vSpeed), Solid_obj) == false){
		y += sign(vSpeed);
	}
	vSpeed = 0;
} 

if x < room_width / 2 {
	var nearestWall = instance_nearest(x,y,Solid_obj);
	if (place_meeting(x,y,nearestWall)) {
		hSpeed = 1;	
	}
} 

var _movingPlat = instance_place(x,y + max(1,vSpeed), Tutorial_platform_obj);
if (_movingPlat and bbox_bottom - 1 <= _movingPlat.bbox_top) {
if keyboard_check_pressed(ord("S")) {
	audio_play_sound(Player_fall_platform_snd,1,false);
	y += 2;
}
if !keyboard_check_pressed(ord("S")) {
	if vSpeed > 0 {
			while(!place_meeting(x, y + sign(vSpeed), Tutorial_platform_obj)){
				y += sign(vSpeed);
				aerial = true;
			}
			vSpeed = 0;
			aerial = false;
	}
	
	var speed_ = global.globalSpeed / 2;
	
	if !(place_meeting(x - speed_ - hSpeed,y,Solid_obj)) {
		x -= speed_;
	}
	
}
}
var _movingPlat2 = instance_place(x,y + max(1,vSpeed), Floor_obj);
if (_movingPlat2 and bbox_bottom - 5 <= _movingPlat2.bbox_top) {

	if vSpeed > 0 {
			while(!place_meeting(x, y + sign(vSpeed), Floor_obj)){
				y += sign(vSpeed);
				aerial = true;
			}
			vSpeed = 0;
			aerial = false;
	}

}

}

function activateDash(timerSet_) {
	
	var keyA = keyboard_check(ord("A"));
	var keySpace = keyboard_check_pressed(vk_space);
	
	if keySpace {
				
		dashDist = 125;
				
		if keyA {
			dashDist /= 1.25;
			if dashDist > 0 {
			dashDist = -abs(dashDist);
			}
			hSpeed = -6;	
		} else {
			if dashDist < 0 {
			dashDist = abs(dashDist);
			}
			hSpeed = 6;
		}
		audio_play_sound(Player_dash_snd,1,false);
		oCamera.beginShake(true,20);
		sprite_index = Robot_dash_spr;
		image_index = 0;
				
		if place_meeting(x + dashDist,y,Solid_obj) {
					
			var inst_ = instance_nearest(x + dashDist,y,Solid_obj);
					
			if dashDist > 0 {
			dashX = x + (inst_.bbox_left - bbox_right) - 20;
			} else {
			dashX = x + (inst_.bbox_right - bbox_left) + 25;
			}
					
		} else {
			dashX = x + dashDist;	
		}
				
		var myDashEft = instance_create_depth(x,y,depth,Dash_eft);
				
		if dashDist < 0 {
			myDashEft.image_xscale = -1;	
		}
				
		for (var i = 0; i < 10; i++) {
			var myParticle = instance_create_depth(x,y + random_range(-5,5),depth,Particle_eft);
			myParticle.speed = random_range(3,5);
			myParticle.direction = random_range(150,210);
					
			if dashDist < 0 {
				myDashEft.direction += 180;	
			}
		}
				
		oTutorial.dashUIColor = #FFFFFF;
		dashCoolDown = timerSet_;
		currentState = playerState.dashing;	
	}	
}

loseHp = function() {
	hit = true;
	changeHitStats = true;
}