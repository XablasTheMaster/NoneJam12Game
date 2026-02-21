velh=0;
velv=0;
vel=5;
grv = .4;

jmp_force = -7;

#region keys
left=false;
right=false;
up=false
down=false;
jmp=false;
shoot=false;
#endregion

estado = noone;
estado_string = "";
chao=noone;

get_input = function()
{
	left = keyboard_check(vk_left);
	right = keyboard_check(vk_right);
	jmp = keyboard_check_pressed(ord("X"));
	shoot = keyboard_check(ord("Z"));
}

checa_chao = function()
{
	chao = place_meeting(x,y+1,obj_ground);
}

apply_move = function()
{
	velh = (right - left) * vel;
}

apply_grav = function()
{
	velv += grv;	
}


estado_idle = function()
{
	estado_string = "ïdle";
	sprite_index = spr_playerF_idle;
	apply_grav()
	if (left xor right or up xor down)
	{
		estado = estado_move;
	}
	
	if(shoot)
	{
		sprite_index = spr_playerF_idle_shoot	
	}
	
	if (jmp)
	{
		velv = jmp_force
		estado = estado_jump;	
	}
}	

estado_move = function()
{
	estado_string = "move";
	apply_move();
	sprite_index = spr_playerF_run
	
	if(velh==0)
	{
		estado = estado_idle;	
	}
	
	if (shoot)
	{
		sprite_index = spr_player_run_shoot;
	}
	
	if (jmp)
	{
		velv = jmp_force
		estado = estado_jump;	
	}
}

estado_jump = function()
{
	estado_string = "jmp"
	sprite_index = spr_playerF_jmp_up;
	apply_move();
	apply_grav();
	//if (velv > 0) caindo
	//if (velv < 0) subindo
	
	if(chao)
	{
		estado = estado_idle;	
	}
}	

estado=estado_idle;