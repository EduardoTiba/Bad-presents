function sfx(sfx_asset, priority, min_pitch, max_pitch){
	randomise();
	audio_play_sound(sfx_asset, priority, false, , , random_range(min_pitch, max_pitch));
}