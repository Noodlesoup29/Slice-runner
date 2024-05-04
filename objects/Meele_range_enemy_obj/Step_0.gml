/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

var padding_ = 20;
var yRange = 20;

if setValues {
	xMaxWidth = follow.sprite_width - padding_ * 2;
	xDist = random_range(padding_,xMaxWidth);
	setValues = false;
}

switch currentState {
	
	case enemyState.walking:
	
		if mySound != noone {
			mySound = noone;	
		}
	
		if hSpeed == 0 and sprite_index != Frog_attack_spr{
			sprite_index =  Frog_idle_spr;
		}
		
		if idleTimer > 0 {
			
			if sprite_index == Frog_attack_spr {
				
				if instance_exists(oPlayer) {
					if oPlayer.x > x {
						image_xscale = -1;	
					} else {
						image_xscale = 1;
					}
				}
				
				if image_index >= image_number - 2 {
					sprite_index = Frog_idle_spr;
				}
			} else {
				sprite_index = Frog_idle_spr;
			}
			
			if x > follow.bbox_right - 25 {
				x = follow.bbox_right - 25;
			}
			
			if x < follow.bbox_left + 25 {
				x = follow.bbox_left + 25;
			}

			xDist = random_range(padding_,xMaxWidth);
			idleTimer--
		} else {
			
			if x > follow.bbox_right - 25 {
				x = follow.bbox_right - 25;
			}
			
			if x < follow.bbox_left + 25 {
				x = follow.bbox_left + 25;
			}

			sprite_index = Frog_spr;
			if (x < (follow.x + xDist)) and (x < follow.bbox_right - 25 and x > follow.bbox_left + 25){
				
				if x + hSpeed * 3 > (follow.x + xDist) {
					idleTimer = irandom_range(30,120);	
				}
				
				image_xscale = -1;
				x += hSpeed;
			}
			
			if (x > (follow.x + xDist)) and (x < follow.bbox_right - 25 and x > follow.bbox_left + 25){
				
				if x - hSpeed * 3 < (follow.x + xDist) {
					idleTimer = irandom_range(30,120);	
				}
				
				image_xscale = 1;
				x -= hSpeed;
			}
			
			if x > follow.bbox_right - 25 {
				idleTimer = irandom_range(30,120);	
			}
			
			if x < follow.bbox_left + 25 {
				idleTimer = irandom_range(30,120);	
			}
			
		}
		
		shootCool = 30;
		
		if instance_exists(oPlayer) and oPlayer.currentState != playerState.death{
			if point_distance(x,y,x,oPlayer.y) < yRange and x < 512 and point_distance(x,y,oPlayer.x,y) < 200{
				sprite_index = Frog_idle_spr;
				currentState = enemyState.attacking;	
			}
		}
	
	break;
	
	case enemyState.attacking:
	
		if hSpeed == 0 and sprite_index != Frog_attack_spr{
			sprite_index =  Frog_idle_spr;
		}
		
		if sprite_index == Frog_attack_spr {
			if image_index >= image_number - 1 {
				idleTimer = irandom_range(30,120);	
				currentState = enemyState.walking;	
			}
			
			if (image_index >= 8 and image_index < image_number - 1) {
				if mySound == noone {
					mySound = audio_play_sound(Frog_lick_snd,1,false);
				}
			}
		}
		
		if sprite_index != Frog_attack_spr {
			
			if shootCool > 0 {
			
				if instance_exists(oPlayer) and (point_distance(x,y,oPlayer.x,y) > (sprite_get_bbox_right(Frog_attack_spr) - sprite_get_bbox_left(Frog_attack_spr))) and (x < follow.bbox_right - 25 and x > follow.bbox_left + 25){
					if oPlayer.x > x {
						x += hSpeed;
					} else {
						x -= hSpeed;
					}
					sprite_index = Frog_spr;
				} else {
					sprite_index = Frog_idle_spr;
					shootCool--;
				}
		
			} else {
				
				if instance_exists(oPlayer) {
					if point_distance(x,y,oPlayer.x,y) < (sprite_get_bbox_right(Frog_attack_spr) - sprite_get_bbox_left(Frog_attack_spr)) {
						image_index = 0;
						sprite_index = Frog_attack_spr;
					}
				} else {
					sprite_index = Frog_idle_spr;
				}
			
			}
			
			if instance_exists(oPlayer) {
				if point_distance(x,y,x,oPlayer.y) > yRange and point_distance(x,y,oPlayer.x,y) > 200{
					idleTimer = 30;
					currentState = enemyState.walking;	
				}
			}

			if instance_exists(oPlayer){
				if oPlayer.x > x {
					image_xscale = -1;	
				} else {
					image_xscale = 1;
				}
			}
		
		}
		
		
	
	break;
	
	case enemyState.death:
	
		
	
	break;
	
}