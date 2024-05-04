/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
if y > other.y and other.vSpeed > 0 {
	if other.currentState != playerState.dashing {
		if other.dashGraceTimer <= 0 {
			if sprite_index == Frog_attack_spr {
				if (image_index >= 8 and image_index < image_number - 1) {
					other.loseHp();
				}
			} else {
				other.loseHp();
			}
		}
	}
}

if other.currentState == playerState.dashing{
	givePlayerDashBack();
	
	if myAudio == noone {
		myAudio = audio_play_sound(Enemy_death_snd,1,false);	
	}
	
	currentState = enemyState.death;
}

