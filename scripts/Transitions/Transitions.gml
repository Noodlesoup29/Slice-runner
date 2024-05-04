// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function TransitionSequence (_type) {
global.midTransition = true;
if (layer_exists("transition")) layer_destroy("transition");
var _lay = layer_create(-999999, "transition");

layer_sequence_create(_lay,0,0,_type);

}

function transitionStart(_room, _typeOut, _typeIn){
	
	if !(global.midTransition) {
		
		global.roomTarget = _room;
		TransitionSequence(_typeOut);
		layer_set_target_room(_room);
		TransitionSequence(_typeIn);
		layer_reset_target_room();
		
		return true;
		
	}
	else return false;

}

function changeRoom(){
	oManager.pauseAllSounds = true;
	saveGame();
	room_goto(global.roomTarget);
}

function TransitionFinished() {
	layer_sequence_destroy(self.elementID);
	global.midTransition = false;
}

function lowerSound() {
	
	audio_group_set_gain(MusicSoundGroup,0,800);
	
}

function lowerSoundExt(desiredValue_) {
	
	audio_group_set_gain(MusicSoundGroup,desiredValue_,800);
	audio_group_set_gain(SoundEffects,desiredValue_,800);
	
}

function raiseSound() {
	
	audio_group_set_gain(MusicSoundGroup,1,800);
	audio_group_set_gain(SoundEffects,1,800);
	
}
