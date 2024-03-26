/// @description Insert description here
// You can write your code in this editor

if sprite_index == Drop_enemy_atk_spr {
	if other.currentState != playerState.dashing {
		if other.dashGraceTimer <= 0 {
			other.currentState = playerState.death;
		}
	}	
}










