/// @description Insert description here
// You can write your code in this editor

if shake {

	xCoor += random_range(-shakeNum,shakeNum);
	yCoor += random_range(-shakeNum,shakeNum);
	
	shakeNum *= .90;
	
	if shakeNum < 1 {
		shake = false;	
	}
	
}














