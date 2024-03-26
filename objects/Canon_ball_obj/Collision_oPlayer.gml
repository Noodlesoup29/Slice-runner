/// @description Insert description here
// You can write your code in this editor


if other.currentState != playerState.dashing and delete_ == false and other.dashGraceTimer <= 0{
	other.currentState = playerState.death;
}

