params["_side"];

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 20;

_taskDescription = format["FIA Special Forces have set up 3 checkpoints in the green zone, destroy them. Reward: $%1", _MoneyGainTimes];
_taskMarker = ["seize_fia_checkpoint_task","map"] call BIS_fnc_taskSetType;

[true, ["seize_fia_checkpoint_task_south"], [_taskDescription, "MAIN QUEST: Destroy FIA South Checkpoint", _taskMarker], [3084.46,11954.8,29.3773], 1, 3, true] call BIS_fnc_taskCreate;
["seize_fia_checkpoint_task_south","destroy"] call BIS_fnc_taskSetType;

[true, ["seize_fia_checkpoint_task_east"], [_taskDescription, "MAIN QUEST: Destroy FIA East Checkpoint", _taskMarker], [4270.27,12332.6,44.1989], 1, 3, true] call BIS_fnc_taskCreate;
["seize_fia_checkpoint_task_east","destroy"] call BIS_fnc_taskSetType;

[true, ["seize_fia_checkpoint_task_north"], [_taskDescription, "MAIN QUEST: Destroy FIA North Checkpoint", _taskMarker], [4280.68,13924,28.9656], 1, 3, true] call BIS_fnc_taskCreate;
["seize_fia_checkpoint_task_north","destroy"] call BIS_fnc_taskSetType;

player setVariable["seize_fia_checkpoint_task_var_east", true];
player setVariable["seize_fia_checkpoint_task_var_north", true];
player setVariable["seize_fia_checkpoint_task_var_south", true];

//south barricade [3084.46,11954.8,29.3773];

_object1 = createVehicle ["Land_HBarrier_3_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object1 setVectorDirAndUp [[0.150356,-0.988285,0.0261814],[0.0186626,0.0293151,0.999396]];
_object1 setPosASL [3077.15,11960.2,29.2823];
_object2 = createVehicle ["Land_HBarrier_3_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object2 setVectorDirAndUp [[-0.989774,-0.140837,0.0226141],[0.0186626,0.0293151,0.999396]];
_object2 setPosASL [3076.56,11957.5,29.4262];
_object3 = createVehicle ["Land_BarGate_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object3 setVectorDirAndUp [[-0.169827,0.985474,0],[0,0,1]];
_object3 setPosASL [3083,11962.1,29.2287];
_object4 = createVehicle ["Land_SandbagBarricade_01_hole_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object4 setVectorDirAndUp [[-0.235566,0.971858,0],[0,0,1]];
_object4 setPosASL [3089.8,11962.8,29.236];
_object5 = createVehicle ["Land_CinderBlocks_01_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object5 setVectorDirAndUp [[-0.264363,0.964242,-0.0187057],[-0.00267442,0.0186627,0.999822]];
_object5 setPosASL [3088.24,11960.8,29.268];
_object6 = createVehicle ["Land_CinderBlocks_01_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object6 setVectorDirAndUp [[0.959325,0.282291,-0.00270315],[-0.00267442,0.0186627,0.999822]];
_object6 setPosASL [3088.47,11961.8,29.2483];
_object7 = createVehicle ["Land_TyreBarrier_01_line_x6_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object7 setVectorDirAndUp [[0.990731,0.133972,-0.0224306],[0.0186626,0.0293151,0.999396]];
_object7 setPosASL [3075.42,11957,29.448];
_object8 = createVehicle ["Land_SandbagBarricade_01_half_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object8 setVectorDirAndUp [[0.957853,0.287259,0],[0,0,1]];
_object8 setPosASL [3094.34,11962.1,29.3216];
_object9 = createVehicle ["Land_TyreBarrier_01_line_x6_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object9 setVectorDirAndUp [[0.224144,-0.974361,0.0194746],[-0.0173282,0.0159953,0.999722]];
_object9 setPosASL [3092.32,11963.3,29.2613];
_object1 enableSimulationGlobal false;
_object2 enableSimulationGlobal false;
_object3 enableSimulationGlobal false;
_object4 enableSimulationGlobal false;
_object5 enableSimulationGlobal false;
_object6 enableSimulationGlobal false;
_object7 enableSimulationGlobal false;
_object8 enableSimulationGlobal false;
_object9 enableSimulationGlobal false;

//north barricade [4280.68,13924,28.9656]

_object1 = createVehicle ["Land_HBarrier_3_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object1 setVectorDirAndUp [[0.905959,0.420721,0.0472465],[-0.0452868,-0.0146532,0.998867]];
_object1 setPosASL [4278.74,13915.9,28.7422];
_object2 = createVehicle ["Land_HBarrier_3_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object2 setVectorDirAndUp [[0.41273,-0.910838,0.00535061],[-0.0452868,-0.0146532,0.998867]];
_object2 setPosASL [4281.46,13916,28.9283];
_object3 = createVehicle ["Land_BarGate_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object3 setVectorDirAndUp [[-0.898222,-0.439542,0],[0,0,1]];
_object3 setPosASL [4275.41,13921.3,28.6809];
_object4 = createVehicle ["Land_SandbagBarricade_01_hole_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object4 setVectorDirAndUp [[-0.866706,-0.498819,0],[0,0,1]];
_object4 setPosASL [4272.85,13926.6,28.6489];
_object5 = createVehicle ["Land_TyreBarrier_01_line_x6_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object5 setVectorDirAndUp [[0.871302,0.487542,0.0559997],[-0.0492724,-0.0266247,0.99843]];
_object5 setPosASL [4271.11,13929.9,28.643];
_object6 = createVehicle ["Land_TyreBarrier_01_line_x6_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object6 setVectorDirAndUp [[0.871302,0.487542,0.0559997],[-0.0492724,-0.0266247,0.99843]];
_object6 setPosASL [4270.83,13931.5,28.6707];

_object1 enableSimulationGlobal false;
_object2 enableSimulationGlobal false;
_object3 enableSimulationGlobal false;
_object4 enableSimulationGlobal false;
_object5 enableSimulationGlobal false;
_object6 enableSimulationGlobal false;

//east barricade [4270.27,12332.6,44.1989];

_object1 = createVehicle ["Land_HBarrier_3_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object1 setVectorDirAndUp [[0.602477,0.798127,0.00388704],[-0.039967,0.0253049,0.998881]];
_object1 setPosASL [4271.83,12324.8,44.383];
_object2 = createVehicle ["Land_HBarrier_3_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object2 setVectorDirAndUp [[0.791733,-0.609159,0.0456544],[-0.031983,0.0332979,0.998934]];
_object2 setPosASL [4274.15,12326.3,44.4598];
_object3 = createVehicle ["Land_BarGate_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object3 setVectorDirAndUp [[-0.611998,-0.790859,0],[0,0,1]];
_object3 setPosASL [4266.85,12328.5,44.149];
_object4 = createVehicle ["Land_TyreBarrier_01_line_x6_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object4 setVectorDirAndUp [[-0.786341,0.6136,-0.0718562],[-0.0651943,0.0332441,0.997319]];
_object4 setPosASL [4275.35,12325.8,44.5398];
_object5 = createVehicle ["Land_SandbagBarricade_01_hole_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object5 setVectorDirAndUp [[-0.815282,0.579064,0],[0,0,1]];
_object5 setPosASL [4262.12,12333.9,43.9233];
_object6 = createVehicle ["Land_CinderBlocks_01_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object6 setVectorDirAndUp [[0.53921,0.842137,0.00755511],[-0.0306514,0.0106591,0.999473]];
_object6 setPosASL [4261.78,12332.3,43.9283];
_object7 = createVehicle ["Land_CinderBlocks_01_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object7 setVectorDirAndUp [[-0.831345,0.554868,-0.0314128],[-0.0306514,0.0106591,0.999473]];
_object7 setPosASL [4262.27,12331.4,43.9546];

_object1 enableSimulationGlobal false;
_object2 enableSimulationGlobal false;
_object3 enableSimulationGlobal false;
_object4 enableSimulationGlobal false;
_object5 enableSimulationGlobal false;
_object6 enableSimulationGlobal false;
_object7 enableSimulationGlobal false;

_northgroup = createGroup[resistance,true];
_southgroup = createGroup[resistance,true];
_eastgroup = createGroup[resistance,true];

_type = "I_Survivor_F";
_init = "northgroup_scav = this;";
_skill = 0.75;
_group = _northgroup;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5,6];
{
    _spawn = [[4280.68,13924,28.9656], 8, 20] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [northgroup_scav] call efa_fnc_equip;
    doStop northgroup_scav;
} foreach _array;

_type = "I_Survivor_F";
_init = "eastgroup_scav = this;";
_skill = 0.75;
_group = _eastgroup;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5,6];
{
    _spawn = [[4270.27,12332.6,44.1989], 8, 20] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [eastgroup_scav] call efa_fnc_equip;
    doStop eastgroup_scav;
} foreach _array;

_type = "I_Survivor_F";
_init = "southgroup_scav = this;";
_skill = 0.75;
_group = _southgroup;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5,6];
{
    _spawn = [[3084.46,11954.8,29.3773], 8, 20] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    0 = [southgroup_scav] call efa_fnc_equip;
    doStop southgroup_scav;
} foreach _array;

[northgroup_scav,independent,true] execVM "functions\fnc_efa_faction_equip.sqf";
[eastgroup_scav,independent,true] execVM "functions\fnc_efa_faction_equip.sqf";
[southgroup_scav,independent,true] execVM "functions\fnc_efa_faction_equip.sqf";

waitUntil {sleep 1; ({alive _x} count units _eastgroup) < 1 and ({alive _x} count units _northgroup) < 1 and ({alive _x} count units _southgroup) < 1};
["seize_fia_checkpoint_task_east","SUCCEEDED"] call BIS_fnc_taskSetState;
["seize_fia_checkpoint_task_north","SUCCEEDED"] call BIS_fnc_taskSetState;
["seize_fia_checkpoint_task_south","SUCCEEDED"] call BIS_fnc_taskSetState;

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 20;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_bounty_target","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";