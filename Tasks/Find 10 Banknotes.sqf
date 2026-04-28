params["_side"];

if("task_find_10_banknotes" call BIS_fnc_taskState == "ASSIGNED" or "task_find_10_banknotes" call BIS_fnc_taskState == "CREATED" or "task_find_10_banknotes" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_find_10_banknotes" call BIS_fnc_taskCompleted) exitWith {["task_find_10_banknotes"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Find 10 Banknotes.sqf"};


_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_find_10_banknotes","search"] call BIS_fnc_taskSetType;

_playerSide = side player;
[_playerSide, ["task_find_10_banknotes"], [_taskDescription, "Find and extract with 10 banknotes", _taskMarker], objNull, 1, 3, true] call BIS_fnc_taskCreate;
["task_find_10_banknotes","search"] call BIS_fnc_taskSetType;

_myTrigger = "homeBaseMarker";
waitUntil{sleep 3; {_x == "rvg_money"} count magazines player >= 10 and player inArea _myTrigger};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
sleep 6;
["task_find_10_banknotes","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
sleep 0.1;
for "_i" from 1 to 10 do
{
	player removeItem "rvg_money";
};
[player] execVM "Perk System\XP\fnc_questXP.sqf";