params["_side"];

if("task_extract_from_purple_zone" call BIS_fnc_taskState == "ASSIGNED" or "task_extract_from_purple_zone" call BIS_fnc_taskState == "CREATED" or "task_extract_from_purple_zone" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_extract_from_purple_zone" call BIS_fnc_taskCompleted) exitWith {["task_extract_from_purple_zone"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Extract From Purple Zone.sqf"};


_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_extract_from_purple_zone","map"] call BIS_fnc_taskSetType;

[player, ["task_extract_from_purple_zone"], [_taskDescription, "Extract from the purple zone", _taskMarker], objNull, 1, 3, true] call BIS_fnc_taskCreate;
["task_extract_from_purple_zone","map"] call BIS_fnc_taskSetType;

waitUntil{sleep 3; player inArea "homeBaseMarker" and player getVariable "Zone" == "purplezone"};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_extract_from_purple_zone","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";