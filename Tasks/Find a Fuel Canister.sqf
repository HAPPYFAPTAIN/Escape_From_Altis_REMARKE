params["_side"];

if("task_find_a_fuel_canister" call BIS_fnc_taskState == "ASSIGNED" or "task_find_a_fuel_canister" call BIS_fnc_taskState == "CREATED" or "task_find_a_fuel_canister" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_find_a_fuel_canister" call BIS_fnc_taskCompleted) exitWith {["task_find_a_fuel_canister"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Find a Fuel Canister.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 10;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_find_a_fuel_canister","search"] call BIS_fnc_taskSetType;

_playerSide = side player;
[_playerSide, ["task_find_a_fuel_canister"], [_taskDescription, "Find and extract with a Fuel Canister", _taskMarker], objNull, 1, 3, true] call BIS_fnc_taskCreate;
["task_find_a_fuel_canister","search"] call BIS_fnc_taskSetType;

_myTrigger = "homeBaseMarker";
waitUntil{sleep 3; {_x == "rvg_canisterFuel"} count magazines player >= 1 and player inArea _myTrigger};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 10;

player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
sleep 6;
["task_find_a_fuel_canister","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
sleep 0.1;
player removeItem "rvg_canisterFuel";
[player] execVM "Perk System\XP\fnc_questXP.sqf";