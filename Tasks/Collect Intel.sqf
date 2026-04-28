params["_side"];

if("task_collect_intel" call BIS_fnc_taskState == "ASSIGNED" or "task_collect_intel" call BIS_fnc_taskState == "CREATED" or "task_collect_intel" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_collect_intel" call BIS_fnc_taskCompleted) exitWith {["task_collect_intel"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Collect Intel.sqf"};
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 7;

_pos = selectRandom[[12389.2,14826.5,0],[16640.3,12796.9,11.9972],[20724.6,6586.82,0.120014],[17440,13209,0.591553],[17180.1,13309.3,4.21621],[4158.03,14041.2,0.2],[9747.91,12568.7,0.0897646],[8441.54,12762,0.122372],[12561.2,15921.3,0.528355],[11703.3,15913.7,0.506458]];

_Intel_task_obj = createVehicle["Land_Document_01_F", _pos, [], 0, "NONE"];

[
	_Intel_task_obj,
	"Collect Intel",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"_this distance _target < 10",
	"_caller distance _target < 10",
	{},
	{},
	{
		params ["_target", "_caller", "_actionId", "_arguments"];
		_oldCash = player getVariable "HG_Cash";
		_MoneyGain = player getVariable "MoneyGain";
		_MoneyGainTimes = _MoneyGain * 7;

		player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
		["task_collect_intel","SUCCEEDED"] call BIS_fnc_taskSetState;

		_tasks_completed = player getvariable "tasks_completed";
		player setVariable ["tasks_completed",_tasks_completed + 1];
		[player] execVM "Perk System\XP\fnc_questXP.sqf";

        deleteVehicle _target;
	},
	{},
	[],
	3,
	999,
	true,
	true
] remoteExec ["BIS_fnc_holdActionAdd", 0, _Intel_task_obj];

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_collect_intel","documents"] call BIS_fnc_taskSetType;

[true, ["task_collect_intel"], [_taskDescription, "Collect Intel", _taskMarker], _Intel_task_obj, 1, 3, true] call BIS_fnc_taskCreate;

_type = "I_Survivor_F";
_init = "intelScavs_1 = this;";
_skill = 0.8;
_group = createGroup _side;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5];
{
    _spawn = [_Intel_task_obj, 5, 25] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [intelScavs_1] call rvg_fnc_equip;
    doStop intelScavs_1;
} foreach _array;