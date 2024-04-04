/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

doMyAction = function() {
	
	playerFlash();
	oGameManager.dashUIColor = #FFFFFF;
	oPlayer.dashCoolDown = global.dashTimerMax;
	
}