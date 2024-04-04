/// @description Insert description here
// You can write your code in this editor



if other.currentState == playerState.dashing{
	givePlayerDashBack();
	if oTutorial.tutorialState == 13 {
	oTutorial.nextPartExt(180);
	}
	currentState = enemyState.death;
}



