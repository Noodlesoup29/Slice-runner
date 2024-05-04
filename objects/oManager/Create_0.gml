/// @description Insert description here
// You can write your code in this editor
randomize();

audio_group_load(MusicSoundGroup);
audio_group_load(SoundEffects);

window_set_caption("Slice runner!");

global.highScore = 0;
global.coins = 0;
global.midTransition = false;
global.tutorial = true;
global.musicOn = true;
global.sfxOn = true;

global.pause = false;

allObjs[0,0] = noone;
list_of_objs = ds_list_create();
pauseAllSounds = true;
saveOnce = true;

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

global.dashColor = c_white;
global.effectShape = Particle_eft_spr;
global.enemyEffectColor = false;

//Skins
global.deathSprite = Player_death_spr;

global.playerEquiped = "Robot";
global.dashSprite = Robot_dash_spr;
global.fallSprite =  Robot_fall_spr;
global.jumpSprite = Robot_jump_spr;
global.playerSprite = Robot_spr;

#region
//Shop purchases
global.Shop_purchases = ds_map_create();

//Characters
ds_map_add(global.Shop_purchases, "Default_charater", "Purchased");
ds_map_add(global.Shop_purchases, "Character_1", "Not_purchased");
ds_map_add(global.Shop_purchases, "Character_2", "Not_purchased");
ds_map_add(global.Shop_purchases, "Character_3", "Not_purchased");

//Dashes
ds_map_add(global.Shop_purchases, "Default_Dash", "Purchased");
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
ds_map_add(global.Shop_purchases, "Default_effect", "Purchased");
ds_map_add(global.Shop_purchases, "Star_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Moon_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Triangle_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Line_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Diamond_effect", "Not_purchased");
ds_map_add(global.Shop_purchases, "Sprial_effect", "Not_purchased");
#endregion

#region
//Equips
global.Wardrope_character_equips = ds_map_create();
global.Wardrope_dash_equips = ds_map_create();
global.Wardrope_effect_equips = ds_map_create();
global.Wardrope_equip_values = ds_map_create();

//Characters
ds_map_add(global.Wardrope_character_equips, "Default_charater", "Equiped");
ds_map_add(global.Wardrope_character_equips, "Character_1", "Unequiped");
ds_map_add(global.Wardrope_character_equips, "Character_2", "Unequiped");
ds_map_add(global.Wardrope_character_equips, "Character_3", "Unequiped");

//Dashes
ds_map_add(global.Wardrope_dash_equips, "Default_Dash", "Equiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_blue", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_cyan", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_red", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_light_red", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_green", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_light_green", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_yellow", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_light_yellow", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_brown", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_light_brown", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_pink", "Unequiped");
ds_map_add(global.Wardrope_dash_equips, "Dash_light_pink", "Unequiped");

//Enemy Effects
ds_map_add(global.Wardrope_effect_equips, "Default_effect", "Equiped");
ds_map_add(global.Wardrope_effect_equips, "Star_effect", "Unequiped");
ds_map_add(global.Wardrope_effect_equips, "Moon_effect", "Unequiped");
ds_map_add(global.Wardrope_effect_equips, "Triangle_effect", "Unequiped");
ds_map_add(global.Wardrope_effect_equips, "Line_effect", "Unequiped");
ds_map_add(global.Wardrope_effect_equips, "Diamond_effect", "Unequiped");
ds_map_add(global.Wardrope_effect_equips, "Sprial_effect", "Unequiped");

//Equip effects
//Dashes
ds_map_add(global.Wardrope_equip_values, "Default_Dash", c_white);
ds_map_add(global.Wardrope_equip_values, "Dash_blue", #1D3EB1);
ds_map_add(global.Wardrope_equip_values, "Dash_cyan", #2FACDA);
ds_map_add(global.Wardrope_equip_values, "Dash_red", #9C1B4D);
ds_map_add(global.Wardrope_equip_values, "Dash_light_red", #EF6262);
ds_map_add(global.Wardrope_equip_values, "Dash_green", #076029);
ds_map_add(global.Wardrope_equip_values, "Dash_light_green", #A4CC42);
ds_map_add(global.Wardrope_equip_values, "Dash_yellow", #E0C423);
ds_map_add(global.Wardrope_equip_values, "Dash_light_yellow", #F7EC8A);
ds_map_add(global.Wardrope_equip_values, "Dash_brown", #752C3E);
ds_map_add(global.Wardrope_equip_values, "Dash_light_brown", #A14744);
ds_map_add(global.Wardrope_equip_values, "Dash_pink", #BA3FAF);
ds_map_add(global.Wardrope_equip_values, "Dash_light_pink", #F89CC0);

//Enemy Effects
ds_map_add(global.Wardrope_equip_values, "Default_effect", Particle_eft_spr);
ds_map_add(global.Wardrope_equip_values, "Star_effect", Star_eft_spr);
ds_map_add(global.Wardrope_equip_values, "Moon_effect", Moon_eft_spr);
ds_map_add(global.Wardrope_equip_values, "Triangle_effect", Triangle_eft_spr);
ds_map_add(global.Wardrope_equip_values, "Line_effect", Line_eft_spr);
ds_map_add(global.Wardrope_equip_values, "Diamond_effect", Diamond_eft_spr);
ds_map_add(global.Wardrope_equip_values, "Sprial_effect", Spiral_eft_spr);
#endregion

loadGame();