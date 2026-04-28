_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;

["kill_ChDKZLeader", true] call BIS_fnc_deleteTask;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["kill_ChDKZLeader","kill"] call BIS_fnc_taskSetType;

_skill = 1;
_rank = "COLNEL";
_spawn = [0,0,0];
_unit = "CUP_O_RU_Officer";

_unit createUnit [[0,0,0],creategroup [resistance,true],"ChDKZ_Leader = this; this setUnitLoadout getUnitLoadout ChDKZLeader;",0.5,"PRIVATE"];
ChDKZ_Leader setposATL getposATL ChDKZLeader;
deleteVehicle ChDKZLeader;

[side player, ["kill_ChDKZLeader"], [_taskDescription, "Kill ChDKZ Leader", _taskMarker], ChDKZ_Leader, 1, 3, true] call BIS_fnc_taskCreate;
["kill_ChDKZLeader","kill"] call BIS_fnc_taskSetType;

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;

_type = "I_Survivor_F";
_init = "defend_ChDKZLeader = this;";
_skill = 0.8;
_group = createGroup resistance;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5,6,7,8];
{
    _spawn = [getposATL ChDKZ_Leader, 13, 30] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [defend_ChDKZLeader] call rvg_fnc_equip;
    doStop defend_ChDKZLeader;
} foreach _array;

waitUntil{sleep 2; !alive ChDKZ_Leader};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 15;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["kill_ChDKZLeader","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";