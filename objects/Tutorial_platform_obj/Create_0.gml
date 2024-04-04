/// @description Insert description here
// You can write your code in this editor

image_xscale = random_range(3,9);

var loc1_ = 197;
var loc2_ = 120;

yPlace = ds_list_create();
ds_list_add(yPlace, loc1_);
ds_list_add(yPlace, loc2_);

var lengthOfList = ds_list_size(yPlace) - 1;
if global.platformSwitch == 1 {
	y = ds_list_find_value(yPlace, lengthOfList);
} else if global.platformSwitch == -1 {
	y = ds_list_find_value(yPlace, lengthOfList - 1);
}
global.platformSwitch = -global.platformSwitch;

while (place_meeting(x,y,Platform_obj)) {
	
	lengthOfList--;
	y = ds_list_find_value(yPlace, lengthOfList);
	
	if lengthOfList <= 0 {
		instance_destroy();
		exit;
	}
	
}

spawnEnemy = true;
spawnEnemyChosen = noone;

//debug = chosenAttack




