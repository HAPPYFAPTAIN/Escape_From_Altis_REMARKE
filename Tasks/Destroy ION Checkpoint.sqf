params["_side"];

if("seize_ion_checkpoint_task" call BIS_fnc_taskState == "ASSIGNED" or "seize_ion_checkpoint_task" call BIS_fnc_taskState == "CREATED" or "seize_ion_checkpoint_task" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{player setVariable ["tasksAmount",5]};
if("seize_ion_checkpoint_task" call BIS_fnc_taskCompleted) exitWith {["seize_ion_checkpoint_task"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Destroy ION Checkpoint.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 20;

_taskDescription = format["PMC operators have set up a checkpoint in the blue zone, secure it. Reward: $%1", _MoneyGainTimes];
_taskMarker = ["seize_ion_checkpoint_task","map"] call BIS_fnc_taskSetType;

[true, ["seize_ion_checkpoint_task"], [_taskDescription, "MAIN QUEST: Secure PMC Checkpoint", _taskMarker], [17940.4,11878,0], 1, 3, true] call BIS_fnc_taskCreate;
["seize_ion_checkpoint_task","destroy"] call BIS_fnc_taskSetType;

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 20;

player setVariable["seize_ion_checkpoint_task_var", true];


_skill = 0.8;
_rank = "PRIVATE";
_array = [1,2,3,4,5,6,7,8];
_group = createGroup[_side,true];
{
    _init = "ION_Defender_0 = this;";
    _spawn = [[17941.4,11876.5,0.0014267], 7, 20] call BIS_fnc_findSafePos;
    _type = selectRandom 
        [
            "CUP_I_PMC_Bodyguard_M4", 
            "CUP_I_PMC_Soldier_MG", 
            "CUP_I_PMC_Medic", 
            "CUP_I_PMC_Soldier_AT", 
            "CUP_I_PMC_Soldier_GL_M16A2", 
            "CUP_I_PMC_Soldier", 
            "CUP_I_PMC_Soldier_M4A3", 
            "CUP_I_PMC_Contractor2"
        ];
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    doStop ION_Defender_0;
} foreach _array;
[ION_Defender_0,west,true] execVM "functions\fnc_efa_faction_equip.sqf";