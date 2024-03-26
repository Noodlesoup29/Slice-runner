/// @description Insert description here
// You can write your code in this editor

Collisions();

mask_index = Player_spr;

var keyA = keyboard_check(ord("A"));
var keyS = keyboard_check(ord("S"));
var keyD = keyboard_check(ord("D"));
var keyW = keyboard_check_pressed(ord("W"));
var keyWHold = keyboard_check(ord("W"));
var keySpace = keyboard_check_pressed(vk_space);
var keySpaceHold = keyboard_check(vk_space);

x += hSpeed;
y += vSpeed;

if oGameManager.currentGameState == gameState.Play {
	
	switch currentState {
	
	case playerState.walking:
	
		if vSpeed == 0 {
			aerial = false;
		} else {
			
			aerial = true;
		}
		vSpeed += grav;
		
		if fadeGraceTimer > 0 {
			
			if fadeTimer > 0 {
				fadeTimer--;	
			} else {
				var myFade = instance_create_depth(x,y,depth, Dash_fade_eft);
				myFade.image_speed = 0;
				myFade.image_index = image_index;
				myFade.image_alpha = 0.8;
				fadeTimer = 1;	
			}
			
			fadeGraceTimer--	
		}
		
		if dashGraceTimer > 0 {
			dashGraceTimer--;	
		}
		
		if dashCoolDown > 0 {
			dashCoolDown--;	
		} else {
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
				oCamera.beginShake(true,20);
				sprite_index = Player_dash_spr;
				image_index = 0;
				
				if place_meeting(x + dashDist,y,Solid_obj) {
					
					var inst_ = instance_nearest(x + dashDist,y,Solid_obj);
					
					if dashDist > 0 {
					dashX = x + (inst_.bbox_left - bbox_right) - 20;
					} else {
					dashX = x + (inst_.bbox_right - bbox_left) + 20;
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
				dashCoolDown = global.dashTimerMax;
				currentState = playerState.dashing;	
			}
		}
	
		if aerial {
			
			if keyA {
				hSpeed = lerp(hSpeed,-maxSpeed,0.2);
			}
		
			if keyD {
				hSpeed = lerp(hSpeed,maxSpeed,0.2);
			}
		
			if keyA + keyD == 0 {
				hSpeed = lerp(0,hSpeed,0.80);
			}
			
			if vSpeed <= 0 {
				
				sprite_index = Player_jump_spr;
				
				if keyWHold {
					grav = lerp(0.2,grav, .2);	
				} else {
					grav = 0.4;	
				}
			} else {
				sprite_index = Player_fall_spr;
				grav = 0.4
			}
			
			valueReset = true;
		} else {
			
			if valueReset {
				vSpeed = 0;
				valueReset = false;
			}
			
			sprite_index = Player_spr;
			
			if keyA {
				hSpeed = lerp(hSpeed,-maxSpeed,0.05);
			}
		
			if keyD {
				hSpeed = lerp(hSpeed,maxSpeed,0.05);
			}
		
			if keyA + keyD == 0 {
				hSpeed = lerp(0,hSpeed,0.80);
			}
			
			if keyW {
				
				for (var i = 0; i < 10; i++) {
					instance_create_depth(x,bbox_bottom,depth - 1,Dirt_particle_eft);	
				}
				
				vSpeed = -6;	
			}
			
		}	
		
	break;
	
	case playerState.dashing:
	
	sprite_index = Player_dash_spr;
	
	if image_index >= image_number - 1 {
		image_index = image_number - 1;
	}
	
	var myFade = instance_create_depth(x,y,depth, Dash_fade_eft);
	myFade.image_speed = 0;
	myFade.image_index = image_index;
	myFade.image_alpha = 0.8;
	
	fadeGraceTimer = 15;
	dashGraceTimer = 30;
	vSpeed = 0;

	x = lerp(x,dashX,0.2);
	
	if (x > dashX and dashDist > 0) or (x < dashX and dashDist < 0){
		if dashDist > 0 {
			hSpeed = 4;
		} else {
			hSpeed = -2;
		}
		vSpeed = 2;
		currentState = playerState.walking;	
	}
	
	break;
	
	case playerState.death:
	
	if GODMODE == false {
	oGameManager.currentGameState = gameState.Lose;
	} else {
		currentState = playerState.walking;	
	}
	
	break;
	
	}
	
		
}

if oGameManager.currentGameState == gameState.Lose {
	if deathOneTimer {
	oCamera.beginShake(true,25);
	image_index = 0;
	deathOneTimer = false;
	}
	
	hSpeed = 0;
	vSpeed = 0;
	
	sprite_index = Player_death_spr;
	
	if image_index >= image_number - 2 {
		instance_destroy();
	}
}

















