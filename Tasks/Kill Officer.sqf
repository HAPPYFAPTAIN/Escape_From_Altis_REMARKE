params["_side"];

if("task_kill_hvt" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_hvt" call BIS_fnc_taskState == "CREATED" or "task_kill_hvt" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_kill_hvt" call BIS_fnc_taskCompleted) exitWith {["task_kill_hvt"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Kill Officer.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;

_selectRandomGroup = _this select 0;

_group = creategroup _selectRandomGroup;
_skill = 1;
_rank = "PRIVATE";
_spawn = selectRandom[hvt_spawn_1,hvt_spawn_2,hvt_spawn_3];
_unit = selectRandom["rhs_vdv_officer_armored","CUP_O_RU_Officer_VDV_M_EMR","CUP_O_RU_Officer_M_EMR","rhs_vmf_emr_officer_armored","CUP_I_UN_CDF_Officer_MNT","CUP_I_GUE_Commander"];

_unit createUnit [getposATL _spawn,creategroup [east,true],"hvt_1 = this;",0.5,"PRIVATE"];
hvt_1 setposATL getposATL _spawn;

_groupSelect = _this select 0;
_type = "I_Survivor_F";
_init = "defendOfficer_1 = this;";
_skill = 0.8;
_group = createGroup _groupSelect;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5];
{
    _spawn = [hvt_1, 15, 25] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [defendOfficer_1] call rvg_fnc_equip;
    doStop defendOfficer_1;
    defendOfficer_1 setBehaviour "AWARE";
} foreach _array;

[hvt_1] join defendOfficer_1;
[hvt_1] join grpNull;
doStop hvt_1;


_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_hvt",'kill'] call BIS_fnc_taskSetType;

[true, ["task_kill_hvt"], [_taskDescription, "Kill High Ranking Officer", _taskMarker], hvt_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_hvt",'kill'] call BIS_fnc_taskSetType;

waitUntil{sleep 2; !alive hvt_1};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_kill_hvt","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";