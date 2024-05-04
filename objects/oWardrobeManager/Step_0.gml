/// @description Insert description here
// You can write your code in this editor


switch (currentTab) {
	
	case "character":
		
		pageCount = 4;
		var catagory_ = global.Wardrope_character_equips;
		
		switch (page) {
			
			case 1:
			
				var dictName_ = "Default_charater";
				setMannequin(Character_1_shop_spr, dictName_);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 2:
			
				var dictName_ = "Character_1";
				setMannequin(Character_4_shop_spr, dictName_);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 3:
			
				var dictName_ = "Character_2";
				setMannequin(Character_2_shop_spr, dictName_);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 4:
			
				var dictName_ = "Character_3";
				setMannequin(Character_3_shop_spr, dictName_);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
		}
		
	break;
	
	case "dashes":
		
		pageCount = 13;
		var catagory_ = global.Wardrope_dash_equips;
		
		switch (page) {
			
			case 1:
			
				var dictName_ = "Default_Dash";
				setMannequinColor(Dash_shop_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 2:
			
				var dictName_ = "Dash_blue";
				setMannequinColor(Dash_shop_spr, dictName_, #1D3EB1);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 3:
			
				var dictName_ = "Dash_cyan";
				setMannequinColor(Dash_shop_spr, dictName_, #2FACDA);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;

			break;
			
			case 4:
			
				var dictName_ = "Dash_red";
				setMannequinColor(Dash_shop_spr, dictName_, #9C1B4D);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 5:
			
				var dictName_ = "Dash_light_red";
				setMannequinColor(Dash_shop_spr, dictName_, #EF6262);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 6:
				
				var dictName_ = "Dash_green";
				setMannequinColor(Dash_shop_spr, dictName_, #076029);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 7:
			
				var dictName_ = "Dash_light_green";
				setMannequinColor(Dash_shop_spr, dictName_, #A4CC42);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;

			break;
			
			case 8:
			
				var dictName_ = "Dash_yellow";
				setMannequinColor(Dash_shop_spr, dictName_, #E0C423);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 9:
			
				var dictName_ = "Dash_light_yellow";
				setMannequinColor(Dash_shop_spr, dictName_, #F7EC8A);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 10:
			
				var dictName_ = "Dash_brown";
				setMannequinColor(Dash_shop_spr, dictName_, #752C3E);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 11:
			
				var dictName_ = "Dash_light_brown";
				setMannequinColor(Dash_shop_spr, dictName_, #A14744);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 12:
				
				var dictName_ = "Dash_pink";
				setMannequinColor(Dash_shop_spr, dictName_, #BA3FAF);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 13:
			
				var dictName_ = "Dash_light_pink";
				setMannequinColor(Dash_shop_spr, dictName_, #F89CC0);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
		}
		
	break;
	
	case "effects":
		
		pageCount = 7;
		var catagory_ = global.Wardrope_effect_equips;
		
		switch (page) {
			
			case 1:
			
				var dictName_ = "Default_effect";
				setMannequinColor(Particle_eft_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 2:
				
				var dictName_ = "Star_effect";
				setMannequinColor(Star_eft_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 3:
				
				var dictName_ = "Moon_effect";
				setMannequinColor(Moon_eft_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 4:
			
				var dictName_ = "Triangle_effect";
				setMannequinColor(Triangle_eft_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 5:
				
				var dictName_ = "Line_effect";
				setMannequinColor(Line_eft_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 6:
					
				var dictName_ = "Diamond_effect";
				setMannequinColor(Diamond_eft_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
			
			break;
			
			case 7:
				
				var dictName_ = "Sprial_effect";
				setMannequinColor(Spiral_eft_spr, dictName_, c_white);
				Equip_btn_obj.myDictName = dictName_;
				Equip_btn_obj.myCatagory = catagory_;
				
			break;
			
		}
		
	break;
	
}


