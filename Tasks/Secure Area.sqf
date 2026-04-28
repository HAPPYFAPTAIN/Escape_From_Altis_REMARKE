params["_side"];

if("secure_area_task" call BIS_fnc_taskState == "ASSIGNED" or "secure_area_task" call BIS_fnc_taskState == "CREATED" or "secure_area_task" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("secure_area_task" call BIS_fnc_taskCompleted) exitWith {["secure_area_task"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Secure Area.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["secure_area_task","map"] call BIS_fnc_taskSetType;

_taskPos = selectRandom[secure_area_task_red_zone, secure_area_task_green_zone, secure_area_task_yellow_zone, secure_area_task_black_zone];

[true, ["secure_area_task"], [_taskDescription, "Secure Area", _taskMarker], _taskPos, 1, 3, true] call BIS_fnc_taskCreate;
["secure_area_task","map"] call BIS_fnc_taskSetType;

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

player setVariable["secure_area_task", true];

_groupSelect = _this select 0;
_type = "I_Survivor_F";
_init = "areaHolders_1 = this;";
_skill = 0.8;
_group = createGroup _groupSelect;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5];
{
    _spawn = [_taskPos, 12, 20] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [areaHolders_1] call efa_fnc_equip;
    doStop areaHolders_1;
} foreach _array;
