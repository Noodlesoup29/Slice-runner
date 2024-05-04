/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

particle_create_timer = 0;

if global.eventActive == false {
	audio_play_sound(Fly_dash_snd,1,false);
} else {
	if oEventManager.chosenEvent != "fly-enemy-swarm" {
		audio_play_sound(Fly_dash_snd,1,false);
	}
}