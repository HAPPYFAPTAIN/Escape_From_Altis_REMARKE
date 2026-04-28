params["_side","_taskSide"];

if("task_ambush_un_sf_event_1" call BIS_fnc_taskState == "ASSIGNED" or "task_ambush_un_sf_event_1" call BIS_fnc_taskState == "CREATED" or "task_ambush_un_sf_event_1" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_events.sqf"};
if("task_ambush_un_sf_event_1" call BIS_fnc_taskCompleted) exitWith {["task_ambush_un_sf_event_1"] call BIS_fnc_deleteTask; [_side] execVM "functions\fnc_events.sqf"};

_MoneyGain = player getVariable "MoneyGain";

_group = creategroup [_side,true];
_spawn = selectRandom[[3704.9,12211,0],[3939.85,12871.6,0],[4010.23,13179.7,0],[4159.29,13392,0],[10108.3,11339.7,0],[10612,12211.4,0],[9331.18,12515.8,0],[10481.7,11481.2,0],[11323.2,15338,0],[12378.2,14977.2,0],[17431.2,13165.9,0],[16823.9,12701.1,0],[17505.4,12248.4,0],[17412.2,13695.3,0],[9469.89,20314.1,0],[10231.4,19068.3,0]];

"CUP_B_CZ_SpecOps_TL_DES" createUnit [_spawn,_group,"UN_SF_SL_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_MG_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_MG_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_GL_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_GL_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_Scout_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_Scout_DES_1 = this;",0.8,"PRIVATE"];
[group UN_SF_SL_1, getPos UN_SF_SL_1, 600] call BIS_fnc_taskPatrol;

_taskDescription = format["A UN Special Forces recon patrol team has been rumored to be touring the zones. Kill them."];
_taskMarker = ["task_ambush_un_sf_event_1",'kill'] call BIS_fnc_taskSetType;

[_taskSide select 0, ["task_ambush_un_sf_event_1"], [_taskDescription, "EVENT: Ambush UN Special forces patrol", _taskMarker], UN_SF_SL_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_ambush_un_sf_event_1",'kill'] call BIS_fnc_taskSetType;
[_taskSide select 1, ["task_ambush_un_sf_event_1"], [_taskDescription, "EVENT: Ambush UN Special forces patrol", _taskMarker], UN_SF_SL_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_ambush_un_sf_event_1",'kill'] call BIS_fnc_taskSetType;
{
	_x addEventHandler ["Killed", {
		params ["_unit", "_killer", "_instigator", "_useEffects"];
		if(side _unit == side _killer) exitWith {};
		_oldCash = _killer getVariable "HG_Cash";
		_MoneyGain = _killer getVariable "MoneyGain";
		_MoneyGainTimes = _MoneyGain * 5;
		_killer setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
	}];
} foreach units group UN_SF_SL_1;

waitUntil
{
	sleep 3; 
	!alive UN_SF_SL_1 and !alive CUP_B_CZ_SpecOps_MG_DES_1 and !alive CUP_B_CZ_SpecOps_GL_DES_1 and !alive CUP_B_CZ_SpecOps_DES_1 and !alive CUP_B_CZ_SpecOps_Scout_DES_1
};

["task_ambush_un_sf_event_1","SUCCEEDED"] call BIS_fnc_taskSetState;