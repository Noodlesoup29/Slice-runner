/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
if y > other.y and other.vSpeed > 0 {
	if other.currentState != playerState.dashing {
		if other.dashGraceTimer <= 0 {
			if sprite_index == Frog_attack_spr {
				if (image_index >= 8 and image_index < image_number - 1) {
					other.currentState = playerState.death;
				}
			} else {
				other.currentState = playerState.death;
			}
		}
	}
}

if other.currentState == playerState.dashing{
	other.dashCoolDown = 0;
	currentState = enemyState.death;
}

