params["_side"];

if("task_kill_un_sf_1" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_un_sf_1" call BIS_fnc_taskState == "CREATED" or "task_kill_un_sf_1" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{};
if("task_kill_un_sf_1" call BIS_fnc_taskCompleted) exitWith {["task_kill_un_sf_1"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Kill UN SF.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;

_group = creategroup [_side,true];
_spawn = selectRandom[[3704.9,12211,0],[3939.85,12871.6,0],[4010.23,13179.7,0],[4159.29,13392,0],[10108.3,11339.7,0],[10612,12211.4,0],[9331.18,12515.8,0],[10481.7,11481.2,0],[11323.2,15338,0],[12378.2,14977.2,0],[17431.2,13165.9,0],[16823.9,12701.1,0],[17505.4,12248.4,0],[17412.2,13695.3,0],[9469.89,20314.1,0],[10231.4,19068.3,0]];

"CUP_B_CZ_SpecOps_TL_DES" createUnit [_spawn,_group,"UN_SF_SL_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_MG_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_MG_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_GL_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_GL_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_Scout_DES" createUnit [UN_SF_SL_1,group UN_SF_SL_1,"CUP_B_CZ_SpecOps_Scout_DES_1 = this;",0.8,"PRIVATE"];
[group UN_SF_SL_1, getPos UN_SF_SL_1, 600] call BIS_fnc_taskPatrol;
[UN_SF_SL_1,west,true] execVM "functions\fnc_efa_faction_equip.sqf";

_group = creategroup [_side,true];
_spawn = selectRandom[[3704.9,12211,0],[3939.85,12871.6,0],[4010.23,13179.7,0],[4159.29,13392,0],[10108.3,11339.7,0],[10612,12211.4,0],[9331.18,12515.8,0],[10481.7,11481.2,0],[11323.2,15338,0],[12378.2,14977.2,0],[17431.2,13165.9,0],[16823.9,12701.1,0],[17505.4,12248.4,0],[17412.2,13695.3,0],[9469.89,20314.1,0],[10231.4,19068.3,0]];

"CUP_B_CZ_SpecOps_TL_DES" createUnit [_spawn,_group,"UN_SF_SL_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_MG_DES" createUnit [UN_SF_SL_2,group UN_SF_SL_2,"CUP_B_CZ_SpecOps_MG_DES_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_GL_DES" createUnit [UN_SF_SL_2,group UN_SF_SL_2,"CUP_B_CZ_SpecOps_GL_DES_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [UN_SF_SL_2,group UN_SF_SL_2,"CUP_B_CZ_SpecOps_DES_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_Scout_DES" createUnit [UN_SF_SL_2,group UN_SF_SL_2,"CUP_B_CZ_SpecOps_Scout_DES_2 = this;",0.8,"PRIVATE"];
[group UN_SF_SL_2, getPos UN_SF_SL_2, 600] call BIS_fnc_taskPatrol;
[UN_SF_SL_2,west,true] execVM "functions\fnc_efa_faction_equip.sqf";

_taskDescription = format["2 UN Special Forces recon teams have been rumored to be touring the zones. Kill them. Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_un_sf_1",'kill'] call BIS_fnc_taskSetType;

[side player, ["task_kill_un_sf_1"], [_taskDescription, "MAIN QUEST: Eliminate The UN Special Forces Team", _taskMarker], UN_SF_SL_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_un_sf_1",'kill'] call BIS_fnc_taskSetType;

taskMarker = ["task_kill_un_sf_1",'kill'] call BIS_fnc_taskSetType;

[side player, ["task_kill_un_sf_2"], [_taskDescription, "MAIN QUEST: Eliminate The UN Special Forces Team", _taskMarker], UN_SF_SL_2, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_un_sf_2",'kill'] call BIS_fnc_taskSetType;

waitUntil
{
	sleep 3; 
	!alive UN_SF_SL_1 and !alive CUP_B_CZ_SpecOps_MG_DES_1 and !alive CUP_B_CZ_SpecOps_GL_DES_1 and !alive CUP_B_CZ_SpecOps_DES_1 and !alive CUP_B_CZ_SpecOps_Scout_DES_1 and
	!alive UN_SF_SL_2 and !alive CUP_B_CZ_SpecOps_MG_DES_2 and !alive CUP_B_CZ_SpecOps_GL_DES_2 and !alive CUP_B_CZ_SpecOps_DES_2 and !alive CUP_B_CZ_SpecOps_Scout_DES_2
};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_kill_un_sf_1","SUCCEEDED"] call BIS_fnc_taskSetState;
["task_kill_un_sf_2","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";
