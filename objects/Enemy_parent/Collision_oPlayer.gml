/// @description Insert description here
// You can write your code in this editor

if y > other.y and other.vSpeed > 0 {
	if other.currentState != playerState.dashing {
		if other.dashGraceTimer <= 0 {
			other.loseHp();
		}
	}
}

if other.currentState == playerState.dashing{
	givePlayerDashBack();
	currentState = enemyState.death;
}




