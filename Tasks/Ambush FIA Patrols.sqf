params["_side"];

if("task_kill_fia_sf_1" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_fia_sf_1" call BIS_fnc_taskState == "CREATED" or "task_kill_fia_sf_1" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{};
if("task_kill_fia_sf_1" call BIS_fnc_taskCompleted) exitWith {["task_kill_fia_sf_1"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Ambush FIA Patrols.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;

_group = creategroup [_side,true];

"CUP_B_CZ_SpecOps_TL_DES" createUnit [[11706.2,16255.6,0],_group,"FIA_SF_SL_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_MG_DES" createUnit [FIA_SF_SL_1,group FIA_SF_SL_1,"CUP_B_CZ_SpecOps_MG_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_GL_DES" createUnit [FIA_SF_SL_1,group FIA_SF_SL_1,"CUP_B_CZ_SpecOps_GL_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [FIA_SF_SL_1,group FIA_SF_SL_1,"CUP_B_CZ_SpecOps_DES_1 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_Scout_DES" createUnit [FIA_SF_SL_1,group FIA_SF_SL_1,"CUP_B_CZ_SpecOps_Scout_DES_1 = this;",0.8,"PRIVATE"];
[group FIA_SF_SL_1, getPos FIA_SF_SL_1, 600] call BIS_fnc_taskPatrol;

_group = creategroup [_side,true];

"CUP_B_CZ_SpecOps_TL_DES" createUnit [[11830.9,15355.9,0],_group,"FIA_SF_SL_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_MG_DES" createUnit [FIA_SF_SL_2,group FIA_SF_SL_2,"CUP_B_CZ_SpecOps_MG_DES_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_GL_DES" createUnit [FIA_SF_SL_2,group FIA_SF_SL_2,"CUP_B_CZ_SpecOps_GL_DES_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [FIA_SF_SL_2,group FIA_SF_SL_2,"CUP_B_CZ_SpecOps_DES_2 = this;",0.8,"PRIVATE"];
"CUP_B_CZ_SpecOps_Scout_DES" createUnit [FIA_SF_SL_2,group FIA_SF_SL_2,"CUP_B_CZ_SpecOps_Scout_DES_2 = this;",0.8,"PRIVATE"];
[group FIA_SF_SL_2, getPos FIA_SF_SL_2, 600] call BIS_fnc_taskPatrol;

_taskDescription = format["2 FIA Special Forces recon teams have been rumored to be conducting recon the red zone. Kill them. Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_fia_sf_1",'kill'] call BIS_fnc_taskSetType;

[side player, ["task_kill_fia_sf_1"], [_taskDescription, "MAIN QUEST: Eliminate The FIA Special Forces Patrol", _taskMarker], FIA_SF_SL_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_fia_sf_1",'kill'] call BIS_fnc_taskSetType;

taskMarker = ["task_kill_fia_sf_1",'kill'] call BIS_fnc_taskSetType;

[side player, ["task_kill_fia_sf_2"], [_taskDescription, "MAIN QUEST: Eliminate The FIA Special Forces Patrol", _taskMarker], FIA_SF_SL_2, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_fia_sf_2",'kill'] call BIS_fnc_taskSetType;
[FIA_SF_SL_1,resistance,false] execVM "functions\fnc_efa_faction_equip.sqf";
[FIA_SF_SL_2,resistance,false] execVM "functions\fnc_efa_faction_equip.sqf";
waitUntil
{
	sleep 3; 
	!alive FIA_SF_SL_1 and !alive CUP_B_CZ_SpecOps_MG_DES_1 and !alive CUP_B_CZ_SpecOps_GL_DES_1 and !alive CUP_B_CZ_SpecOps_DES_1 and !alive CUP_B_CZ_SpecOps_Scout_DES_1 and
	!alive FIA_SF_SL_2 and !alive CUP_B_CZ_SpecOps_MG_DES_2 and !alive CUP_B_CZ_SpecOps_GL_DES_2 and !alive CUP_B_CZ_SpecOps_DES_2 and !alive CUP_B_CZ_SpecOps_Scout_DES_2
};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_kill_fia_sf_1","SUCCEEDED"] call BIS_fnc_taskSetState;
["task_kill_fia_sf_2","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";

