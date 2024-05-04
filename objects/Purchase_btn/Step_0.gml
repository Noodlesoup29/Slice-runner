/// @description Insert description here
// You can write your code in this editor
if global.midTransition == false and follow != noone{
	if place_meeting(x,y,oCursor) and follow.purchased == false{
		if global.coins >= myCost {
			audio_play_sound(Purchase_snd,1,false);
			follow.myPurchaseFunc(dictionaryName);
			global.coins -= myCost;
		}
	}
}


