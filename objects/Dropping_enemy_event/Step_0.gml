/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
if bbox_right < -20 or (!instance_exists(follow) and follow != noone){
	instance_destroy();	
	exit;
}

switch currentState {
	
	case enemyState.walking:
	
	if initialeFollow == false{
		sprite_index = Drop_enemy_spr;	
		
		var dest_ = 48;
		if y + 1 < dest_ {
			y = lerp(y,dest_,0.1);	
		} else {
			initialeFollow = true;	
		}
	} else {
		
		if oGameManager.currentGameState == gameState.Lose {
			x -= global.globalSpeed;	
		} else {
			
			if instance_exists(oPlayer) {
				
				if x > oPlayer.x {
					x -= num;
				} else {
					x += num;
				}
				
				num = lerp(0,num, .98);
				
			}
			
		}
	
		timer--;
		
		if timer < 0 {
			image_index = 0;
			sprite_index = Drop_enemy_atk_spr;	
			currentState = enemyState.attacking;
		}
		
	}
	
	break;
	
	case enemyState.attacking:
	
	if sprite_index == Drop_enemy_atk_spr {
		if image_index >= image_number - 1 {
			image_speed = 0;
		}
		
		if fadeEft > 0 {
			fadeEft--;	
		} else {
			
			var myFade = instance_create_depth(x,y,depth + 1,General_fade_eft);
			myFade.setFade(sprite_index, 1, .8, -1,0.8);
			myFade.image_index = image_index;
			
			fadeEft = 3;
		}
		
		if image_index >= 2 {
			y += vSpeed 	
			
			if playSound {
				audio_play_sound(Fly_dash_snd,1,false, 0.8);	
				playSound = false;
			}
			
			if vSpeed < 8 {
				vSpeed += 0.1;
			}
		}
	}
	
	if sprite_index == Drop_enemy_land_spr {
		if image_index >= image_number - 1 {
			image_speed = 0;
		}
	}
	
	if fall {
		
		if instance_exists(oPlayer) {
			if oPlayer.x > x {
				x += 0;
			} else {
				x -= 1;
			}
		}
		
		if particleTimer > 0 {
			particleTimer--;	
		} else {
			
			for(var i = 0; i < 5; i++) {
				
				var myEft = instance_create_depth(x,y,depth-1,General_particle_eft);
				myEft.disperseDirectional(random_range(2,4),.90,random_range(90-20,90+20),.9,20);
				myEft.image_xscale = 0.5;
				myEft.image_xscale = 0.5;
				
			}
			
			particleTimer = 1;
		}
		
	} else {
		
		if fallOneTime {
			audio_play_sound(Fly_smash_snd,1,false, 0.8);
			oCamera.beginShake(true,25);
			sprite_index = Drop_enemy_land_spr;
			image_index = 0;
			image_speed = 1;
			fallOneTime = false;
		}
		
		y = Floor_obj.bbox_top;
		
		x -= global.globalSpeed;
	}
	
	if y + vSpeed > Floor_obj.bbox_top {
		fall = false;			
	}
	
	break;
	
	case enemyState.death:
	
		instance_create_depth(x,y - (bbox_bottom - bbox_top) / 2,depth,Slash_eft);
		
		for (var i = 0; i < 10; i++) {
			var myPart_ = instance_create_depth(x,y - (bbox_bottom - bbox_top) / 2,depth,Slash_particle_eft);
			myPart_.direction = (i * 36) + (random_range(-10,10));
		}
		
		instance_destroy();
	
	break;
	
}
