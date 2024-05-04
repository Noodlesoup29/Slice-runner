/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false {
	if place_meeting(x,y,oCursor) {
		if ds_map_find_value(global.Shop_purchases,myDictName) == "Purchased" {
			if ds_map_find_value(myCatagory, myDictName) == "Unequiped" {
				with oWardrobeManager {
					audio_play_sound(Equip_snd,1,false);
					setEquipped(other.myDictName, other.myCatagory);
				}
			}
		}
	}
}
