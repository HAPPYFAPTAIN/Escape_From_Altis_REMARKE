params["_side"];

if("task_kill_acp_officer" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_acp_officer" call BIS_fnc_taskState == "CREATED" or "task_kill_acp_officer" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_kill_acp_officer" call BIS_fnc_taskCompleted) exitWith {["task_kill_acp_officer"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Kill ACP Officer.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;

_taskDescription = format["Our recon teams have spotted an ACP commander in the red zone, kill him. Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_acp_officer",'kill'] call BIS_fnc_taskSetType;

[side player, ["task_kill_acp_officer"], [_taskDescription, "MAIN QUEST: Eliminate ACP commander", _taskMarker], FIA_SF_SL_1, 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_acp_officer",'kill'] call BIS_fnc_taskSetType;

taskMarker = ["task_kill_acp_officer",'kill'] call BIS_fnc_taskSetType;

_group0 = createGroup [east, true];

_object0 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object0 setPosASL [13124.2,16352.1,24.09];
_object0 setDir 236.367;
_object0 setRank "PRIVATE";
_object0 setSkill 0.5;
_object0 setUnitPos "Auto";
_object0 disableAI "PATH";
_group0 selectLeader _object0;

_object1 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object1 setPosASL [13130.7,16353.7,20.7344];
_object1 setDir 0;
_object1 setRank "PRIVATE";
_object1 setSkill 0.5;
_object1 setUnitPos "Auto";
_object1 disableAI "PATH";

_object2 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object2 setPosASL [13130.8,16353.5,24.081];
_object2 setDir 0;
_object2 setRank "PRIVATE";
_object2 setSkill 0.5;
_object2 setUnitPos "Auto";
_object2 disableAI "PATH";

_object3 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object3 setPosASL [13113.7,16343.8,20.6888];
_object3 setDir 236.344;
_object3 setRank "PRIVATE";
_object3 setSkill 0.5;
_object3 setUnitPos "Auto";
_object3 disableAI "PATH";

_object4 = _group0 createUnit ["CUP_O_RU_Officer_M_EMR_V2", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object4 setPosASL [13112,16347,24.1054];
_object4 setDir 90.2941;
_object4 setRank "PRIVATE";
_object4 setSkill 0.5;
_object4 setUnitPos "Auto";
_object4 disableAI "PATH";

_object5 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object5 setPosASL [13116.1,16349.3,24.1];
_object5 setDir 222.844;
_object5 setRank "PRIVATE";
_object5 setSkill 0.5;
_object5 setUnitPos "Auto";
_object5 disableAI "PATH";

_object6 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object6 setPosASL [13114.2,16346,24.1024];
_object6 setDir 0;
_object6 setRank "PRIVATE";
_object6 setSkill 0.5;
_object6 setUnitPos "Auto";
_object6 disableAI "PATH";

_object7 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object7 setPosASL [13118.8,16346.7,20.7499];
_object7 setDir 53.1909;
_object7 setRank "PRIVATE";
_object7 setSkill 0.5;
_object7 setUnitPos "Auto";
_object7 disableAI "PATH";

_object8 = _group0 createUnit ["CUP_O_MVD_Soldier", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object8 setPosASL [13120.8,16347.9,24.094];
_object8 setDir 0;
_object8 setRank "PRIVATE";
_object8 setSkill 0.5;
_object8 setUnitPos "Auto";
_object8 disableAI "PATH";

_type = "I_Survivor_F";
_init = "acp_sf_security = this;";
_skill = 0.5;
_group = creategroup east;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5];
{
    _spawn = [[13130.7,16353.7,1], 12, 20] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [acp_sf_security] call efa_fnc_equip;
    doStop acp_sf_security;
} foreach _array;

[acp_sf_security,east,true] execVM "functions\fnc_efa_faction_equip.sqf";
[_object1,east,false] execVM "functions\fnc_efa_faction_equip.sqf";

_object9 = createVehicle ["Land_CampingTable_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object9 setVectorDirAndUp [[0.49909,-0.86655,-8.78936e-009],[-0.00111902,-0.000644509,0.999999]];
_object9 setPosASL [13114,16347,24.1008];


_object10 = createVehicle ["Land_Map_altis_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object10 setVectorDirAndUp [[0.877832,0.478969,0.000597779],[-0.0010477,0.000672125,0.999999]];
_object10 setPosASL [13113.9,16347,24.9164];
_object10 enableSimulationGlobal false;


_object11 = createVehicle ["Land_Map_unfolded_Altis_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object11 setVectorDirAndUp [[0.905909,0.423472,0.000597779],[-0.00100389,0.000735956,0.999999]];
_object11 setPosASL [13114.5,16347.2,24.917];
_object11 enableSimulationGlobal false;


_intelObject = createVehicle ["Laptop_EP1", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_intelObject setVectorDirAndUp [[-0.932027,0.362389,0.000595715],[0.000157181,-0.0012396,0.999999]];
_intelObject setPosASL [13113.3,16346.7,24.9157];

[
	_intelObject,
	"Take intel",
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
        ["task_kill_acp_officer","SUCCEEDED"] call BIS_fnc_taskSetState;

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