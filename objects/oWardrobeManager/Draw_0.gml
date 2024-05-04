/// @description Insert description here
// You can write your code in this editor

draw_self();

textCenter();

switch (currentTab) {
	case "character":
		draw_text(x,bbox_top + 30, "Characters");
	break;
	case "dashes":
		draw_text(x,bbox_top + 30, "Dashes");
	break;
	case "effects":
		draw_text(x,bbox_top + 30, "Effects");
	break;
}

draw_text(x, bbox_top + 60, string(page) + "/" + string(pageCount));

draw_text_ext_transformed(175,24, "Wardrobe", 0,999, 2, 2, 0);

draw_set_halign(fa_left);
draw_text_ext_transformed(20,80, "Catagories:", 0,999, 1, 1, 0); 

