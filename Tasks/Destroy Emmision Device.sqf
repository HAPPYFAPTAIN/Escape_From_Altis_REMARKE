params["_side"];
switch (_side) do
{
	case west:
	{
		UN_Defender_groupSide = east;
	};
	case resistance:
	{
		UN_Defender_groupSide = west;
	};
	case east:
	{
		UN_Defender_groupSide = resistance;
	};
};

titleText ["", "BLACK", 3, true, true];
3 fadesound 0;
3 fademusic 0;
sleep 4;
_skill = 0.4;
_rank = "PRIVATE";
_array = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16];
_group = createGroup[UN_Defender_groupSide,true];
{
    _init = "UN_Defender_0 = this;";
    _spawn = [[20893.7,19225.3,0.601668], 30, 100] call BIS_fnc_findSafePos;
    _type = selectRandom 
		[
			"CUP_B_CZ_Soldier_DES", 
			"CUP_B_CZ_Soldier_805_DES", 
			"CUP_B_CZ_Soldier_Light_DES", 
			"CUP_B_CZ_Soldier_SL_DES", 
			"CUP_B_CZ_Medic_DES", 
			"CUP_B_CZ_Soldier_805_GL_DES", 
			"CUP_B_CZ_Engineer_DES", 
			"CUP_B_CZ_Soldier_Backpack_DES", 
			"CUP_B_CZ_Soldier_Marksman_DES", 
			"CUP_B_CZ_Soldier_MG_DES"
		];

    _type createUnit [_spawn,_group,_init,_skill,_rank];
    doStop UN_Defender_0;
} foreach _array;

_type = "I_Survivor_F";
_init = "friendlyScavs_0 = this;";
_skill = 1;
_group = player;
_rank = "PRIVATE";
_spawn = getpos player;
_array = [1,2,3,4,5,6,7,8];
{
    _type createUnit [[12119.7,16821.2,0.00154114],_group,_init,_skill,_rank];
    0 = [friendlyScavs_0] call efa_fnc_equip;
} foreach _array;
playMusic "LeadTrack01_F_Heli";
3 fademusic 1;
player setPos [21176.7,18910.9,0.00153351];
{
	if (!(isPlayer _x)) then
	{
		_spawnPos = [position player, 2, 10] call BIS_fnc_findSafePos;
		_x setPos _spawnPos;
		_x setDir 322.292;
		_x setUnitPos "Middle";
		_x setAnimSpeedCoef getAnimSpeedCoef player;
		doStop _x;
	};
} foreach units group player;

player setDir 322.292;
player playAction "PlayerCrouch";
sleep 3;
3 fadesound 1;
titleText ["", "BLACK IN", 3, true, true];

_object0 = createVehicle ["Land_Device_assembled_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object0 setVectorDirAndUp [[-0.463753,0.885964,0],[0,0,1]];
_object0 setPosASL [20893.7,19225.3,11.4417];

_object1 = createVehicle ["Land_Device_assembled_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object1 setVectorDirAndUp [[-0.445034,0.895514,0],[0,0,1]];
_object1 setPosASL [20891.3,19224,11.4417];

_object2 = createVehicle ["C_Van_02_transport_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object2 setVectorDirAndUp [[-0.467651,0.883912,0.00151727],[-0.0376402,-0.0216292,0.999057]];
_object2 setPosASL [21172.7,18902.7,42.5622];
_object2 allowdamage false;

waitUntil {sleep 2; !alive _object0 and !alive _object1};
_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 30;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["destroy_emmision_device","SUCCEEDED"] call BIS_fnc_taskSetState;
_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[true, ["destroy_emmision_device_extract"], ["Extract before reinforcements arrive.", "MAIN QUEST: Extract", "move"], getpos _object2, 1, 3, true] call BIS_fnc_taskCreate;
["destroy_emmision_device_extract","exit"] call BIS_fnc_taskSetType;
[_object2] execVM "Extract.sqf";
playMusic "LeadTrack03_F_EXP";
_array = [1,2,3,4,5];
_group = createGroup[_side,true];
{
    _init = "UN_Defender_0 = this;";
    _spawn = [[20893.7,19225.3,0.601668], 250, 350] call BIS_fnc_findSafePos;
    _type = selectRandom 
		[
			"CUP_B_CZ_Soldier_DES", 
			"CUP_B_CZ_Soldier_805_DES", 
			"CUP_B_CZ_Soldier_Light_DES", 
			"CUP_B_CZ_Soldier_SL_DES", 
			"CUP_B_CZ_Medic_DES", 
			"CUP_B_CZ_Soldier_805_GL_DES", 
			"CUP_B_CZ_Engineer_DES", 
			"CUP_B_CZ_Soldier_Backpack_DES", 
			"CUP_B_CZ_Soldier_Marksman_DES", 
			"CUP_B_CZ_Soldier_MG_DES"
		];

    _type createUnit [_spawn,_group,_init,_skill,_rank];
	UN_Defender_0 setUnitPos "MIDDLE";
    _group addWaypoint [position player, 0];
} foreach _array;

waitUntil{sleep 2; player inArea "homeBaseMarker"};
4 fadeMusic 0;
sleep 3;
["destroy_emmision_device_extract","SUCCEEDED"] call BIS_fnc_taskSetState;
[player] execVM "Perk System\XP\fnc_questXP.sqf";
2 fadeMusic 1;
playMusic "EventTrack02_F_Orange";