params["_side"];

if("task_kill_5_scavs" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_5_scavs" call BIS_fnc_taskState == "CREATED" or "task_kill_5_scavs" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_kill_5_scavs" call BIS_fnc_taskCompleted) exitWith {["task_kill_5_scavs"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Kill 5 Scavs.sqf"};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 7;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_5_scavs",'attack'] call BIS_fnc_taskSetType;

_playerSide = side player;
[_playerSide, ["task_kill_5_scavs"], [_taskDescription, "Kill 5 Scavs", _taskMarker], objNull, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_5_scavs",'attack'] call BIS_fnc_taskSetType;

player setVariable ["taskKill5Scavs",0];

addMissionEventHandler ["EntityKilled",
{
	params ["_killed", "_killer", "_instigator"];

	if(_killer == player and player getVariable "taskKill5Scavs" == 0 or player getVariable "taskKill5Scavs" == 1 or player getVariable "taskKill5Scavs" == 2 or player getVariable "taskKill5Scavs" == 4 or player getVariable "taskKill5Scavs" == 3) then
	{
		_oldtask1 = _killer getVariable "taskKill5Scavs";
		_killer setVariable ["taskKill5Scavs",_oldtask1 + 1];

		if(_killer == player and player getVariable "taskKill5Scavs" == 5) then
		{

			_oldCash = _killer getVariable "HG_Cash";
			_MoneyGain = _killer getVariable "MoneyGain";
			_MoneyGainTimes = _MoneyGain * 5;
			_killer setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
			removeMissionEventHandler ["EntityKilled", _thisEventHandler];
			["task_kill_5_scavs","SUCCEEDED"] call BIS_fnc_taskSetState;
			["task_kill_5_scavs", true] call BIS_fnc_deleteTask;
			_tasks_completed = player getvariable "tasks_completed";
			player setVariable ["tasks_completed",_tasks_completed + 1];
			[player] execVM "Perk System\XP\fnc_questXP.sqf";
		};
	};
}];
