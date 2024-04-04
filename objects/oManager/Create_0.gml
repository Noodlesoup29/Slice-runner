/// @description Insert description here
// You can write your code in this editor
randomize();

window_set_caption("Slice runner!");

global.highScore = 0;
global.coins = 1000;
global.midTransition = false;
global.tutorial = true;

global.pause = false;

allObjs[0,0] = noone;
list_of_objs = ds_list_create();

enum gameState {
	Menu,
	Initialize,
	Play,
	Lose
}

enum playerState {
	walking,
	dashing,
	death
}

enum enemyState {
	walking,
	attacking,
	death
}

enum eventState {
	initiate,
	active,
	over
}

//Shop purchases
global.Shop_purchases = ds_map_create();

//Characters
ds_map_add(global.Shop_purchases, "Character_1", "Not_purchased");
ds_map_add(global.Shop_purchases, "Character_2", "Not_purchased");
ds_map_add(global.Shop_purchases, "Character_3", "Not_purchased");

//Dashes
ds_map_add(global.Shop_purchases, "Dash_blue", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_cyan", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_red", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_light_red", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_green", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_light_green", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_yellow", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_light_yellow", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_brown", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_light_brown", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_pink", "Not_purchased");
ds_map_add(global.Shop_purchases, "Dash_light_pink", "Not_purchased");

//Enemy Effects
ds_map_add(global.Shop_purchases, "Star_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Moon_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Triangle_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Line_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Diamond_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Sprial_effect", "Not_purchased");

//Equips

