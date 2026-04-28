_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;

["kill_SOCLeader", true] call BIS_fnc_deleteTask;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["kill_SOCLeader","kill"] call BIS_fnc_taskSetType;

_skill = 1;
_rank = "COLNEL";
_spawn = [0,0,0];
_unit = "CUP_O_RU_Officer";

_unit createUnit [[0,0,0],creategroup [west,true],"SOC_Leader = this; this setUnitLoadout getUnitLoadout SOCLeader;",0.5,"PRIVATE"];
SOC_Leader setposATL getposATL SOCLeader;
deleteVehicle SOCLeader;

[true, ["kill_SOCLeader"], [_taskDescription, "Kill SOC Leader", _taskMarker], SOC_Leader, 1, 3, true] call BIS_fnc_taskCreate;
["kill_SOCLeader","kill"] call BIS_fnc_taskSetType;

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;

_type = "I_Survivor_F";
_init = "defend_SOCLeader = this;";
_skill = 0.8;
_group = createGroup west;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5,6,7,8];
{
    _spawn = [getposATL SOC_Leader, 13, 30] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [defend_SOCLeader] call rvg_fnc_equip;
    doStop defend_SOCLeader;
} foreach _array;

waitUntil{sleep 2; !alive SOC_Leader};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["kill_SOCLeader","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";