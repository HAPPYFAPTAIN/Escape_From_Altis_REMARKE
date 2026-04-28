_killScavs = ["task_kill_pmc"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_kill_pmc",'attack'] call BIS_fnc_taskSetType;
    [true, ["task_kill_pmc"], [_taskDescription, "Eliminate The PMC Group", _taskMarker], objNull, 1, 3, false] call BIS_fnc_taskCreate;
    sleep 1;
    ["task_kill_pmc",pmc_CUP_I_PMC_Soldier_GL] call BIS_fnc_taskSetDestination;
};

_killScavs = ["task_kill_5_scavs"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_kill_5_scavs",'attack'] call BIS_fnc_taskSetType;
    [true, ["task_kill_5_scavs"], [_taskDescription, "Kill 5 Scavs", _taskMarker], objNull, 1, 3, false] call BIS_fnc_taskCreate;
    ["task_kill_5_scavs",'attack'] call BIS_fnc_taskSetType;
};

_killScavs = ["task_kill_hvt"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_kill_hvt",'kill'] call BIS_fnc_taskSetType;

    [true, ["task_kill_hvt"], [_taskDescription, "Kill High Ranking Officer", _taskMarker], hvt_1, 1, 3, false] call BIS_fnc_taskCreate;
};

_killScavs = ["task_kill_10_scavs"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_kill_10_scavs",'attack'] call BIS_fnc_taskSetType;

    [true, ["task_kill_10_scavs"], [_taskDescription, "Kill 10 Scavs", _taskMarker], objNull, 1, 3, false] call BIS_fnc_taskCreate;
};

_killScavs = ["task_bounty_target"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_bounty_target",'attack'] call BIS_fnc_taskSetType;
    _taskName = format["Kill %1", name bounty_target_1];
    [true, ["task_bounty_target"], [_taskDescription, _taskName, _taskMarker], bounty_target_1, 1, 3, false] call BIS_fnc_taskCreate;
    ["task_bounty_target",'kill'] call BIS_fnc_taskSetType;
};

_killScavs = ["task_collect_intel"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_collect_intel","documents"] call BIS_fnc_taskSetType;

    [true, ["task_collect_intel"], [_taskDescription, "Collect Intel", _taskMarker], _Intel_task_obj, 1, 3, false] call BIS_fnc_taskCreate;
};

_killScavs = ["task_find_a_fuel_canister"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_find_a_fuel_canister","search"] call BIS_fnc_taskSetType;

    [true, ["task_find_a_fuel_canister"], [_taskDescription, "Find and extract with a Fuel Canister", _taskMarker], objNull, 1, 3, false] call BIS_fnc_taskCreate;
};

_killScavs = ["secure_area_task"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["secure_area_task","map"] call BIS_fnc_taskSetType;
    player setVariable["secure_area_task", true];

    _taskPos = selectRandom[secure_area_task_red_zone, secure_area_task_green_zone, secure_area_task_yellow_zone, secure_area_task_black_zone];
    [true, ["secure_area_task"], [_taskDescription, "Secure Area", _taskMarker], _taskPos, 1, 3, false] call BIS_fnc_taskCreate;
};

_killScavs = ["task_find_a_toolbox"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_find_a_toolbox","search"] call BIS_fnc_taskSetType;

    [true, ["task_find_a_toolbox"], [_taskDescription, "Find and extract with a Toolbox", _taskMarker], objNull, 1, 3, false] call BIS_fnc_taskCreate;
};

_killScavs = ["task_find_10_banknotes"] call BIS_fnc_taskState;
if(_killScavs == "CREATED" or _killScavs == "AUTOASSIGNED" or _killScavs == "ASSIGNED") then
{
    _MoneyGain = player getVariable "MoneyGain";
    _MoneyGainTimes = _MoneyGain * 7;
    _taskDescription = format["Reward: $%1", _MoneyGainTimes];
    _taskMarker = ["task_find_10_banknotes","search"] call BIS_fnc_taskSetType;

    [true, ["task_find_10_banknotes"], [_taskDescription, "Find and extract with 10 banknotes", _taskMarker], objNull, 1, 3, false] call BIS_fnc_taskCreate;
};
