params["_side"];

if("task_kill_un_officer" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_un_officer" call BIS_fnc_taskState == "CREATED" or "task_kill_un_officer" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_kill_un_officer" call BIS_fnc_taskCompleted) exitWith {["task_kill_un_officer"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Kill UN Officer.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;

_group = creategroup [_side,true];
_skill = 1;
_rank = "PRIVATE";

"CUP_B_GER_Fleck_Operator_TL" createUnit [[11679.8,15918.3,4],creategroup [_side,true],"hvt_1 = this; this setpos [11679.8,15918.3,4];",0.5,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [[11678.6,15918,4],_group,"this setpos [11678.6,15918,4]; fia_sf_02 = this;",0.5,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [[11683.3,15920.3,4],_group,"this setpos [11683.3,15920.3,4]",0.5,"PRIVATE"];
"CUP_B_CZ_SpecOps_Exp_WDL" createUnit [[11678.5,15916,4],_group,"this setpos [11678.5,15916,4]",0.5,"PRIVATE"];
"CUP_B_CZ_SpecOps_Recon_DES" createUnit [[11684.6,15912.2,4],_group,"this setpos [11684.6,15912.2,4]",0.5,"PRIVATE"];
"CUP_B_CZ_SpecOps_DES" createUnit [[11686.4,15915.8,1],_group,"this setpos [11686.4,15915.8,1]",0.5,"PRIVATE"];
"CUP_B_CZ_SpecOps_GL_WDL" createUnit [[11693.5,15915.9,1],_group,"this setpos [11693.5,15915.9,1]",0.5,"PRIVATE"]; 

{
    _x disableAI "PATH";
} foreach units group hvt_1;
{
    _x disableAI "PATH";
} foreach units group fia_sf_02;
_init = "defendOfficer_1 = this;";
_skill = 0.8;
_group = createGroup [_side,true];
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5];
{
    _type = selectRandom 
    [
        "CUP_B_CZ_SpecOps_TL_DES", 
        "CUP_B_CZ_SpecOps_MG_DES", 
        "CUP_B_CZ_SpecOps_GL_DES", 
        "CUP_B_CZ_SpecOps_DES", 
        "CUP_B_CZ_SpecOps_Scout_DES"
    ];

    _spawn = [hvt_1, 15, 25] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    doStop defendOfficer_1;
    defendOfficer_1 setBehaviour "AWARE";
} foreach _array;
[fia_sf_02,resistance,true] execVM "functions\fnc_efa_faction_equip.sqf";
[defendOfficer_1,resistance,true] execVM "functions\fnc_efa_faction_equip.sqf";

_table = createVehicle ["Land_CampingTable_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_table setPosASL [11680.9,15919.1,41.5486];

_table allowdamage false;

_intelObject = createVehicle ["EvPhoto", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_intelObject setVectorDirAndUp [[0,1,0],[0,0,1]];
_intelObject setPosASL [11681,15919.1,42.3677];

_intelObject allowdamage false;


_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_un_officer",'kill'] call BIS_fnc_taskSetType;

[_intelObject,"documents.paa","''Looks like the russians and the ACP have got their hands on some heavy equipment, I wonder what it is. It can't be good.''"] call BIS_fnc_initInspectable;
[true, ["task_kill_un_officer"], [_taskDescription, "MAIN QUEST: Kill NATO officer and search for intel", _taskMarker], hvt_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_un_officer",'kill'] call BIS_fnc_taskSetType;

[
	_intelObject,
	"Read intel",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"_this distance _target < 3",
	"_caller distance _target < 3",
	{},
	{},
	{
		params ["_target", "_caller", "_actionId", "_arguments"];
        _oldCash = _caller getVariable "HG_Cash";
        _MoneyGain = _caller getVariable "MoneyGain";
        _MoneyGainTimes = _MoneyGain * 25;
        _caller setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
        ["task_kill_un_officer","SUCCEEDED"] call BIS_fnc_taskSetState;

        _tasks_completed = _caller getvariable "tasks_completed";
        _caller setVariable ["tasks_completed",_tasks_completed + 1];
        [player] execVM "Perk System\XP\fnc_questXP.sqf";
        deleteVehicle _target;
	},
	{},
	[],
	3,
	999,
	true,
	true
] remoteExec ["BIS_fnc_holdActionAdd", 0, _intelObject];
