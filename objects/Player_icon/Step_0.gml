/// @description Insert description here
// You can write your code in this editor

switch global.playerSprite {
	
	case Robot_spr:
	
		setSpriteFunc(Robot_appear_spr, false);
		
	break;
	
	case Tv_spr:
	
		setSpriteFunc(Tv_appear_spr, true);
	
	break;
	
	case Human_spr:
	
		setSpriteFunc(Human_appear_spr, false);
	
	break;
	
	case Fox_spr:
	
		setSpriteFunc(Fox_appear_spr, false);
	
	break;
	
}


















