/// @description Insert description here
// You can write your code in this editor

Collisions();

mask_index = Robot_spr;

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
		
		if shieldCount >= 1 {
			if myShield == noone {
				myShield = instance_create_depth(x,bbox_bottom - 10,depth - 1, Shield_bubble_obj);	
				myShield.follow = id;
			}
		} else {
			if myShield != noone {
				myShield.delete_ = true;
				myShield = noone;
			}
		}
		
		if invince_frames <= 0 {
			
			if changeHitStats {
				image_alpha = 1;
				changeHitStats = false;
			}
			
			if hit {
			
				if shieldCount == 0 {
					currentState = playerState.death;	
				} else {
					
					if myShield != noone {
						var myShieldEft = instance_create_depth(x,y,depth - 2, Bubble_hit_eft);
						myShieldEft.follow = self;
					}
					
					shieldCount--;	
				}
				audio_play_sound(Player_death_snd,1,false);
				oCamera.beginShake(true,20);
			
			invince_frames = 120;
			hit = false;
			}
		} else {
			if alphaChange {
				if image_alpha > 0 {
					image_alpha -= 0.1;	
				} else {
					alphaChange = false;	
				}
			} else {
				if image_alpha < 1 {
					image_alpha += 0.1;	
				} else {
					alphaChange = true;	
				}
			}
			changeHitStats =true;
			hit = false;
			invince_frames--;
		}
		
		#region Dashing stuff
		
		if dashGraceTimer > 0 {
			dashGraceTimer--;	
		}
		
		if dashCoolDown < global.dashTimerMax {
			dashCoolDown++;	
		}
		
		if dashCoolDown >= dashUISections * 3 {
			dashBool2 = true;
			if dashBool1 {
				audio_play_sound(Dash_section_snd,1,false);
				oGameManager.dashUIColor = #FFFFFF;
				dashBool1 = false;
			}
			activateDash(dashUISections * 2);
			
		} else if dashCoolDown >= dashUISections * 2{
			
			activateDash(dashUISections * 1);
			dashBool1 = true;
			if dashBool2 {
				audio_play_sound(Dash_section_snd,1,false);
				oGameManager.dashUIColor = #FFFFFF;
				dashBool2 = false;
			}
			
		} else if dashCoolDown >= dashUISections{
			dashBool2 = true;
			if dashBool1 {
				audio_play_sound(Dash_section_snd,1,false);
				oGameManager.dashUIColor = #FFFFFF;
				dashBool1 = false;
			}
			activateDash(0);
			
		} else {
			dashBool1 = true;
			dashBool2 = true;
		}
		
		#endregion
	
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
				
				sprite_index = global.jumpSprite;
				
				if keyWHold {
					grav = lerp(0.2,grav, .2);	
				} else {
					grav = 0.4;	
				}
			} else {
				sprite_index = global.fallSprite;
				grav = 0.4
			}
			
			valueReset = true;
		} else {
			
			if valueReset {
				vSpeed = 0;
				valueReset = false;
			}
			
			sprite_index = global.playerSprite;
			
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
				audio_play_sound(Player_jump_snd,1,false);
				vSpeed = -6;	
			}
			
		}	
		
	break;
	
	case playerState.dashing:
	
	sprite_index = global.dashSprite;
	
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
	
	if (x > dashX and dashDist > 0) or (x < dashX and dashDist < 0) or place_meeting(x,y,Solid_obj){
		if dashDist > 0 {
			hSpeed = 4;
		} else {
			hSpeed = -2;
		}
		vSpeed = 2;
		currentState = playerState.walking;	
		exit;
	}

	if dashDist > 0 {
	x = lerp(x,dashX,0.2);
	} else {
	x = lerp(dashX,x,0.8);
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
	
	sprite_index = global.deathSprite;
	
	if image_index >= image_number - 2 {
		instance_destroy();
	}
}

if keyboard_check(vk_right) {

}

if keyboard_check(vk_left) {

}
