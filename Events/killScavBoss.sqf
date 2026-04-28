params["_side","_taskSide"];
if("task_kill_boss_1" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_boss_1" call BIS_fnc_taskState == "CREATED" or "task_kill_boss_1" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_events.sqf"};
if("task_kill_boss_1" call BIS_fnc_taskCompleted) exitWith {["task_kill_boss_1"] call BIS_fnc_deleteTask; ["task_kill_boss_2"] call BIS_fnc_deleteTask;[_side,_taskSide] execVM "Events\killScavBoss.sqf"};

_group = creategroup _side;
_skill = 0.4;
_rank = "PRIVATE";
_spawn = selectRandom[[12674.1,14512.9,0.137331], 
[14624.6,16798.7,5.125], 
[11026.8,15580.3,0.0733833], 
[16948.5,12170.9,0.284534]];

"CUP_O_INS_Story_Lopotev" createUnit [[0,0,0],creategroup [_side,true],"scavBoss_1 = this;",0.5,"PRIVATE"];
scavBoss_1 setpos _spawn;

_type = "I_Survivor_F";
_init = "defendScavBoss_1 = this;";
_skill = 0.5;
_rank = "PRIVATE";
_array = [1,2,3,4,5,6,7];
{
    _spawn = [scavBoss_1, 15, 25] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [defendScavBoss_1] call efa_fnc_equip;
    doStop defendScavBoss_1;
    defendScavBoss_1 setBehaviour "AWARE";
} foreach _array;

[scavBoss_1] join defendScavBoss_1;
[scavBoss_1] join grpNull;
scavBoss_1 disableAI "PATH";

_taskDescription = "Reward: $10,000";
_taskMarker = ["task_kill_boss",'kill'] call BIS_fnc_taskSetType;

[_taskSide select 0, ["task_kill_boss_1"], [_taskDescription, "Kill scav boss", _taskMarker], scavBoss_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_boss_1",'kill'] call BIS_fnc_taskSetType;

[_taskSide select 1, ["task_kill_boss_2"], [_taskDescription, "Kill scav boss", _taskMarker], scavBoss_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_boss_2",'kill'] call BIS_fnc_taskSetType;

[_side, ["task_kill_boss_3"], ["Protect the scav boss at all costs.", "Protect scav boss", _taskMarker], scavBoss_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_boss_3",'kill'] call BIS_fnc_taskSetType;

scavBoss_1 addEventHandler ["Killed", {
	params ["_unit", "_killer", "_instigator", "_useEffects"];
    _oldCash = _killer getVariable "HG_Cash";
    if(side _unit == side _killer) exitWIth {["task_kill_boss_1","SUCCEEDED"] call BIS_fnc_taskSetState;["task_kill_boss_2","SUCCEEDED"] call BIS_fnc_taskSetState;["task_kill_boss_3","FAILED"] call BIS_fnc_taskSetState;};
    _killer setVariable ["HG_Cash",_oldCash + 10000];
    ["task_kill_boss_1","SUCCEEDED"] call BIS_fnc_taskSetState;
    ["task_kill_boss_2","SUCCEEDED"] call BIS_fnc_taskSetState;
    ["task_kill_boss_3","FAILED"] call BIS_fnc_taskSetState;
}];
