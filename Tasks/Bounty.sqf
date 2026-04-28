params["_side"];
if("task_bounty_target" call BIS_fnc_taskState == "ASSIGNED" or "task_bounty_target" call BIS_fnc_taskState == "CREATED" or "task_bounty_target" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_bounty_target" call BIS_fnc_taskCompleted) exitWith {["task_bounty_target"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Bounty.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 9;

_trigger = selectRandom [greenZone,purpleZone,redZone,blueZone];

"I_Survivor_F" createUnit [[getPos _trigger, 400, 780] call BIS_fnc_findSafePos,selectRandom[SwitchToBlufor,SwitchToIndfor,switchToOpfor],"bounty_target_1 = this; [this] join grpnull; [this] call rvg_fnc_equip;",1,"PRIVATE"];
[group bounty_target_1, getPos _trigger, 600] call BIS_fnc_taskPatrol;
bounty_target_1 setBehaviour "AWARE";

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_bounty_target",'kill'] call BIS_fnc_taskSetType;
_taskName = format["Kill %1", name bounty_target_1];

[true, ["task_bounty_target"], [_taskDescription, _taskName, _taskMarker], bounty_target_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_bounty_target",'kill'] call BIS_fnc_taskSetType;

waitUntil{sleep 3; !alive bounty_target_1};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 9;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_bounty_target","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";