/// @description Insert description here
// You can write your code in this editor

currentTab = "character";
pageCount = 4;
page = 1;

function switchTab(tabName) {
	currentTab = tabName;
	page = 1;
}

function setMannequin(spriteIndex_, dictionaryName_) {
	
	if ds_map_find_value(global.Shop_purchases, dictionaryName_) == "Purchased" {
		
		Mannequin_obj.image_blend = c_white;
		Mannequin_obj.sprite_index = spriteIndex_;
		
	} else {
		
		Mannequin_obj.image_blend = c_black;
		Mannequin_obj.sprite_index = spriteIndex_;
		
	}
	
}

function setMannequinColor(spriteIndex_, dictionaryName_,color_) {
	
	if ds_map_find_value(global.Shop_purchases, dictionaryName_) == "Purchased" {
		
		Mannequin_obj.image_blend = color_;
		Mannequin_obj.sprite_index = spriteIndex_;
		
	} else {
		
		Mannequin_obj.image_blend = c_black;
		Mannequin_obj.sprite_index = spriteIndex_;
		
	}
	
}

function setEquipped(dictName_, catagory_) {

	var temp = dictName_;
	
	var key = ds_map_find_first(catagory_);
	for(var i = 0; i < ds_map_size(catagory_); i++) {
		key = ds_map_find_next(catagory_, key);
    
		ds_map_set(catagory_, key, "Unequiped");	
	}
	
	ds_map_set(catagory_, temp, "Equiped");
	
	switch (catagory_) {
		
		case global.Wardrope_character_equips:
		
			switch (temp) {
				
				case "Default_charater":
					global.playerEquiped = "Robot";
				break;
				
				case "Character_1":
					global.playerEquiped = "Tv";
				break;
				
				case "Character_2":
					global.playerEquiped = "Human";
				break;
				
				case "Character_3":
					global.playerEquiped = "Fox";
				break;
				
			}
		
		break;
		
		case global.Wardrope_dash_equips:
		
			global.dashColor = ds_map_find_value(global.Wardrope_equip_values, temp);
		
		break;
		
		case global.Wardrope_effect_equips:
		
			global.effectShape = ds_map_find_value(global.Wardrope_equip_values, temp);
		
		break;
		
	}

}