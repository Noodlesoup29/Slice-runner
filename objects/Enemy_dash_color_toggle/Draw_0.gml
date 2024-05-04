/// @description Insert description here
// You can write your code in this editor


if oWardrobeManager.currentTab == "effects" {
draw_self();
textCenter();
if global.enemyEffectColor {
	draw_text(x,y - 10,"On");
} else {
	draw_text(x,y - 10,"Off");
}

draw_set_valign(fa_bottom);

draw_text_ext(x,bbox_top - 5, "Toggle enemy effect color:", 15, 150);

}