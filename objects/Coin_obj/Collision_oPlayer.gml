/// @description Insert description here
// You can write your code in this editor


if speed < 0 {
	
	if audio_is_playing(Coin_collect_snd) {
		audio_stop_sound(Coin_collect_snd);	
	}
	audio_play_sound(Coin_collect_snd,1,false);
	oGameManager.coinsCollected++;
	instance_destroy();	
}




