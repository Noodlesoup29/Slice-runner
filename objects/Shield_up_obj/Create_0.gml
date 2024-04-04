/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

doMyAction = function() {
	
	playerFlash();
	
	if oPlayer.shieldCount < 1 {
		oPlayer.shieldCount++;
	}
	
}