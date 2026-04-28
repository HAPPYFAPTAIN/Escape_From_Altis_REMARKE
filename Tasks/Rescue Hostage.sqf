params["_side"];

if("rescue_hostage_task" call BIS_fnc_taskState == "ASSIGNED" or "rescue_hostage_task" call BIS_fnc_taskState == "CREATED" or "rescue_hostage_task" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("rescue_hostage_task" call BIS_fnc_taskCompleted) exitWith {["rescue_hostage_task"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Rescue Hostage.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["rescue_hostage_task","map"] call BIS_fnc_taskSetType;

_taskPos = selectRandom[[9620.97,20753.3,0],[10188,19766.1,0],[12285,14969.1,0],[12342.8,16789,0],[11757.4,15542.5,0],[3853.01,14034.7,0]];

[side player, ["rescue_hostage_task"], [_taskDescription, "Rescue Hostage", _taskMarker], _taskPos, 1, 3, true] call BIS_fnc_taskCreate;
["rescue_hostage_task","map"] call BIS_fnc_taskSetType;

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 8;

player setVariable["rescue_hostage_task", true];

_type = "I_Survivor_F";
_init = "hostageTakers_1 = this;";
_skill = 0.4;
_group = creategroup _side;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5];
{
    _spawn = [_taskPos, 12, 20] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [hostageTakers_1] call efa_fnc_equip;
    doStop hostageTakers_1;
} foreach _array;

_groupHostage = creategroup side player;
"I_Survivor_F" createUnit [_taskPos,_groupHostage,"hostage_1 = this",_skill,_rank];
0 = [hostage_1] call rvg_fnc_equip;
hostage_1 allowDamage false;
[hostage_1, "Acts_ExecutionVictim_Loop"] remoteExec ["switchMove", 0];
hostage_1 disableAI "MOVE";
hostage_1 setCaptive 1;

[
	hostage_1,
	"Untie",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"_this distance _target < 3",
	"_caller distance _target < 3",
	{},
	{},
	{
		params ["_target", "_caller", "_actionId", "_arguments"];
        [_target, "Acts_ExecutionVictim_Unbow"] remoteExec ["switchMove", 0];
        _target enableAI "MOVE";
        _target allowDamage true;


        _oldCash = _caller getVariable "HG_Cash";
        _MoneyGain = _caller getVariable "MoneyGain";
        _MoneyGainTimes = _MoneyGain * 8;
        _caller setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
        ["rescue_hostage_task","SUCCEEDED"] call BIS_fnc_taskSetState;

        _tasks_completed = player getvariable "tasks_completed";
        _caller setVariable ["tasks_completed",_tasks_completed + 1];
		[player] execVM "Perk System\XP\fnc_questXP.sqf";

	},
	{},
	[],
	3,
	999,
	true,
	true
] remoteExec ["BIS_fnc_holdActionAdd", 0, hostage_1];
