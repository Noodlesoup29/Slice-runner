// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function pauseSounds(){
	if pauseAllSounds {
		audio_stop_all();
		pauseAllSounds = false;
	}
}

function playMySong(mySong_) {
	
	if !audio_is_playing(mySong_) {
		audio_play_sound(mySong_, 1, false);	
	}
	
}

function textCenter() {
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);	
}

function setAllToUneqip() {
	
	var key1 = ds_map_find_first(global.Wardrope_character_equips);
	var key2 = ds_map_find_first(global.Wardrope_dash_equips);
	var key3 = ds_map_find_first(global.Wardrope_effect_equips);
	
	for (var i = 0; i < ds_map_size(global.Wardrope_character_equips); i++) {
		key1 = ds_map_find_next(global.Wardrope_character_equips,key1);
		
	    ds_map_set(global.Wardrope_character_equips, key1, "Unequiped");
	}
	
	for (var i = 0; i < ds_map_size(global.Wardrope_dash_equips); i++) {
	    key2 = ds_map_find_next(global.Wardrope_dash_equips,key2);
		
	    ds_map_set(global.Wardrope_dash_equips, key2, "Unequiped");
	}
	
	for (var i = 0; i < ds_map_size(global.Wardrope_effect_equips); i++) {
	    key3 = ds_map_find_next(global.Wardrope_effect_equips,key3);
		
	    ds_map_set(global.Wardrope_effect_equips, key3, "Unequiped");
	}
	
}

function saveGame() {
	
	var key1 = ds_map_find_first(global.Wardrope_dash_equips);
	var key2 = ds_map_find_first(global.Wardrope_effect_equips);
	
	for (var i = 0; i < ds_map_size(global.Wardrope_dash_equips); i++) {
		key1 = ds_map_find_next(global.Wardrope_dash_equips,key1);
		
	    if (ds_map_find_value(global.Wardrope_dash_equips, key1) == "Equiped") {
	        dashEquip_ = key1;
	        break;
	    }
	}
	
	for (var i = 0; i < ds_map_size(global.Wardrope_effect_equips); i++) {
		key2 = ds_map_find_next(global.Wardrope_effect_equips,key2);
		
	    if (ds_map_find_value(global.Wardrope_effect_equips, key2) == "Equiped") {
	        enemyEquip_ = key2;
	        break;
	    }
	}
	
	var struct_ = {
		highScore_: global.highScore,
		coins_: global.coins,
		tutorial_: global.tutorial,
		soundOn_: global.sfxOn,
		musicOn_: global.musicOn,
		enemyColor_: global.enemyEffectColor,
		
		//Shop purchases
		ShopChar1_: ds_map_find_value(global.Shop_purchases, "Default_charater"),
		ShopChar2_: ds_map_find_value(global.Shop_purchases, "Character_1"),
		ShopChar3_: ds_map_find_value(global.Shop_purchases, "Character_2"),
		ShopChar4_: ds_map_find_value(global.Shop_purchases, "Character_3"),
		
		ShopDash1_: ds_map_find_value(global.Shop_purchases, "Default_Dash"),
		ShopDash2_: ds_map_find_value(global.Shop_purchases, "Dash_blue"),
		ShopDash3_: ds_map_find_value(global.Shop_purchases, "Dash_cyan"),
		ShopDash4_: ds_map_find_value(global.Shop_purchases, "Dash_red"),
		ShopDash5_: ds_map_find_value(global.Shop_purchases, "Dash_light_red"),
		ShopDash6_: ds_map_find_value(global.Shop_purchases, "Dash_green"),
		ShopDash7_: ds_map_find_value(global.Shop_purchases, "Dash_light_green"),
		ShopDash8_: ds_map_find_value(global.Shop_purchases, "Dash_yellow"),
		ShopDash9_: ds_map_find_value(global.Shop_purchases, "Dash_light_yellow"),
		ShopDash10_: ds_map_find_value(global.Shop_purchases, "Dash_brown"),
		ShopDash11_: ds_map_find_value(global.Shop_purchases, "Dash_light_brown"),
		ShopDash12_: ds_map_find_value(global.Shop_purchases, "Dash_pink"),
		ShopDash13_: ds_map_find_value(global.Shop_purchases, "Dash_light_pink"),
		
		ShopEnemy1_: ds_map_find_value(global.Shop_purchases, "Default_effect"),
		ShopEnemy2_: ds_map_find_value(global.Shop_purchases, "Star_effect"),
		ShopEnemy3_: ds_map_find_value(global.Shop_purchases, "Moon_effect"),
		ShopEnemy4_: ds_map_find_value(global.Shop_purchases, "Triangle_effect"),
		ShopEnemy5_: ds_map_find_value(global.Shop_purchases, "Line_effect"),
		ShopEnemy6_: ds_map_find_value(global.Shop_purchases, "Diamond_effect"),
		ShopEnemy7_: ds_map_find_value(global.Shop_purchases, "Sprial_effect"),
		
		WardrobeCharEquip_: string(global.playerEquiped),
		WardrobeDashEquip_: string(dashEquip_),
		WardrobeEnemyEquip_: string(enemyEquip_)
		
	};
	
	
	
	var string_ = json_stringify(struct_);
	var file_ = file_text_open_write("saveFile.txt");
	file_text_write_string(file_, string_);
	file_text_close(file_);
}

function loadGame() {
	if file_exists("saveFile.txt") {
		var file_ = file_text_open_read("saveFile.txt");
		var json_ = file_text_read_string(file_);
		var struct_ = json_parse(json_);
		
		global.coins = struct_.coins_;
		global.highScore = struct_.highScore_;
		global.tutorial = struct_.tutorial_;
		global.sfxOn = struct_.soundOn_;
		global.musicOn = struct_.musicOn_;
		global.enemyEffectColor = struct_.enemyColor_;
		
		//Characters
		ds_map_set(global.Shop_purchases, "Default_charater", struct_.ShopChar1_);
		ds_map_set(global.Shop_purchases, "Character_1", struct_.ShopChar2_);
		ds_map_set(global.Shop_purchases, "Character_2", struct_.ShopChar3_);
		ds_map_set(global.Shop_purchases, "Character_3", struct_.ShopChar4_);

		//Dashes
		ds_map_set(global.Shop_purchases, "Default_Dash", struct_.ShopDash1_);
		ds_map_set(global.Shop_purchases, "Dash_blue", struct_.ShopDash2_);
		ds_map_set(global.Shop_purchases, "Dash_cyan", struct_.ShopDash3_);
		ds_map_set(global.Shop_purchases, "Dash_red", struct_.ShopDash4_);
		ds_map_set(global.Shop_purchases, "Dash_light_red", struct_.ShopDash5_);
		ds_map_set(global.Shop_purchases, "Dash_green", struct_.ShopDash6_);
		ds_map_set(global.Shop_purchases, "Dash_light_green", struct_.ShopDash7_);
		ds_map_set(global.Shop_purchases, "Dash_yellow", struct_.ShopDash8_);
		ds_map_set(global.Shop_purchases, "Dash_light_yellow", struct_.ShopDash9_);
		ds_map_set(global.Shop_purchases, "Dash_brown", struct_.ShopDash10_);
		ds_map_set(global.Shop_purchases, "Dash_light_brown", struct_.ShopDash11_);
		ds_map_set(global.Shop_purchases, "Dash_pink", struct_.ShopDash12_);
		ds_map_set(global.Shop_purchases, "Dash_light_pink", struct_.ShopDash13_);

		//Enemy Effects
		ds_map_set(global.Shop_purchases, "Default_effect", struct_.ShopEnemy1_);
		ds_map_set(global.Shop_purchases, "Star_effect", struct_.ShopEnemy2_);
		ds_map_set(global.Shop_purchases, "Moon_effect", struct_.ShopEnemy3_);
		ds_map_set(global.Shop_purchases, "Triangle_effect", struct_.ShopEnemy4_);
		ds_map_set(global.Shop_purchases, "Line_effect", struct_.ShopEnemy5_);
		ds_map_set(global.Shop_purchases, "Diamond_effect", struct_.ShopEnemy6_);
		ds_map_set(global.Shop_purchases, "Sprial_effect", struct_.ShopEnemy7_);
		
		setAllToUneqip();
		
		global.playerEquiped = struct_.WardrobeCharEquip_;
		
		switch (global.playerEquiped) {
				
			case "Robot":
				ds_map_set(global.Wardrope_character_equips, "Default_charater", "Equiped");
				global.dashSprite = Robot_dash_spr;
				global.fallSprite =  Robot_fall_spr;
				global.jumpSprite = Robot_jump_spr;
				global.playerSprite = Robot_spr;
			break;
	
			case "Tv":
				ds_map_set(global.Wardrope_character_equips, "Character_1", "Equiped");
				global.dashSprite = Tv_dash_spr;
				global.fallSprite = Tv_fall_spr;
				global.jumpSprite = Tv_jump_spr;
				global.playerSprite = Tv_spr;	
			break;
	
			case "Human":
				ds_map_set(global.Wardrope_character_equips, "Character_2", "Equiped");
				global.dashSprite = Human_dash_spr;
				global.fallSprite =  Human_fall_spr;
				global.jumpSprite = Human_jump_spr;
				global.playerSprite = Human_spr;	
			break;
	
			case "Fox":
				ds_map_set(global.Wardrope_character_equips, "Character_3", "Equiped");
				global.dashSprite = Fox_dash_spr;
				global.fallSprite =  Fox_fall_spr;
				global.jumpSprite = Fox_jump_spr;
				global.playerSprite = Fox_spr;
			break;
				
		}
		
		var dashEquiped_ = string(struct_.WardrobeDashEquip_);
		var effectEquiped_ = string(struct_.WardrobeEnemyEquip_);

		ds_map_set(global.Wardrope_dash_equips,dashEquiped_,"Equiped");
		global.dashColor = ds_map_find_value(global.Wardrope_equip_values, dashEquiped_);
		
		ds_map_set(global.Wardrope_effect_equips,effectEquiped_,"Equiped");
		global.effectShape = ds_map_find_value(global.Wardrope_equip_values, effectEquiped_);
		
		file_text_close(file_);
	}
}