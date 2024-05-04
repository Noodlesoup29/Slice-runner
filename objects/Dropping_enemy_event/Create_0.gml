/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

initialeFollow = false;

timer = irandom_range(60,180);
particleTimer = 0;
fadeEft = 0;

vSpeed = 4;
fall = true;
fallOneTime = true;
playSound = true;

num = 3;

audio_play_sound(Fly_appear_snd,1,false, 0.5);