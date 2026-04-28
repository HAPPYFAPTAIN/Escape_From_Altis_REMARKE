params["_player","_side"];
_group = creategroup [_side,true];
_init = "joinGroup_1 = this;";
_skill = 0.5;
_rank = "PRIVATE";
_spawn = [0,0,0];
"B_Soldier_F" createUnit [_spawn,_group,_init,_skill,_rank];
sleep 0.1;
[_player] joinSilent joinGroup_1;
sleep 0.1;
deleteVehicle joinGroup_1;
if(_player getvariable "ACP" != 1 and _player getvariable "FIA" != 1 and _player getvariable "ScavsOfAltis" != 1) exitWith 
{
	_player addRating -100000;
};