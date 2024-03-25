/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

if instance_exists(oPlayer) {
	if x > oPlayer.x {
		image_xscale = 1;	
	} else {
		image_xscale = -1;
	}
}

switch currentState {
	
	case enemyState.walking:
	
		if x < 512 {
			
			shootTimer--;
			myCanonBall = noone;
			if shootTimer < 0 {
				image_index = 0;
				currentState = enemyState.attacking;
				shootTimer = irandom_range(60,180);
			}
			
		}
		
		if onFloor {
			x -= hSpeed;
			sprite_index = Canon_run_spr;
		} else {
			sprite_index = Canon_idle_spr;	
		}
		
	break;
	
	case enemyState.attacking:
	
		sprite_index = Canon_atk_spr;
		
		if image_index >= 5 {
			if myCanonBall == noone {
				if image_xscale == 1 {
					myCanonBall = instance_create_depth(bbox_left,bbox_top + (bbox_bottom-bbox_top) / 4,depth - 1, Canon_ball_obj);
					
					for(var i = 0; i < 20; i++) {
						var myEft = instance_create_depth(bbox_left,bbox_top + (bbox_bottom-bbox_top) / 4,depth - 1, General_particle_eft);
						myEft.disperseDirectional(random_range(3,6), .90, 180 + random_range(45, -45), .93, 10);
						myEft.image_xscale = 0.5;
						myEft.image_yscale = 0.5;
					}
					
				} else {
					myCanonBall = instance_create_depth(bbox_right,bbox_top + (bbox_bottom-bbox_top) / 4,depth - 1, Canon_ball_obj);
					
					for(var i = 0; i < 20; i++) {
						var myEft = instance_create_depth(bbox_left,bbox_top + (bbox_bottom-bbox_top) / 4,depth - 1, General_particle_eft);
						myEft.disperseDirectional(random_range(2,5), .90, random_range(45, -45), .93, 10);
						myEft.image_xscale = 0.5;
						myEft.image_yscale = 0.5;
					}
				
				}
				myCanonBall.follow = id;
			}
		}
		
		if image_index >= image_number - 1 {
			currentState = enemyState.walking;
		}
	
	break;
	
	case enemyState.death:
	
	break;
	
}