/// @description Insert description here
// You can write your code in this editor

draw_self();
textCenter();

if ds_map_find_value(global.Shop_purchases,myDictName) == "Purchased"{
	if ds_map_find_value(myCatagory,myDictName) == "Equiped" {
		draw_text(x,y - 10,"Equiped");
	} else {
		draw_text(x,y - 10,"Unequiped");
	}
} else {
	draw_text(x,y - 10,"Locked");
}