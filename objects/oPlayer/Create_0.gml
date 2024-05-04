/// @description Insert description here
// You can write your code in this editor

GODMODE = false;

sprite_index = global.playerSprite;

if sprite_index == Tv_spr {
	image_xscale = -1;		
}

hSpeed = 0;
vSpeed = 0;
maxSpeed = 2;
grav = 0.2;
deathOneTimer = true;
shieldCount = 0;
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
dashBool2 = false

aerial = false;
valueReset = true;

currentState = playerState.walking;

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
		sprite_index = global.dashSprite;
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
				
		oGameManager.dashUIColor = #FFFFFF;
		dashCoolDown = timerSet_;
		currentState = playerState.dashing;	
	}	
}

loseHp = function() {
	hit = true;
	changeHitStats = true;
}