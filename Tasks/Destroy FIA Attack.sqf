params["_side"];

if("task_kill_fia" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_fia" call BIS_fnc_taskState == "CREATED" or "task_kill_fia" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_kill_fia" call BIS_fnc_taskCompleted) exitWith {["task_kill_fia"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Destroy FIA Attack.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;

_taskDescription = format["The FIA are assembling for an expansion operation, eliminate them. Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_fia",'destroy'] call BIS_fnc_taskSetType;

[side player, ["task_kill_fia"], [_taskDescription, "MAIN QUEST: Eliminate FIA expansion force", _taskMarker], [3804.12,12375.9,0.00148392], 1, 3, true] call BIS_fnc_taskCreate;
["task_kill_fia",'destroy'] call BIS_fnc_taskSetType;

_taskMarker = ["task_kill_fia",'destroy'] call BIS_fnc_taskSetType;

_type = "CUP_O_RU_Survivor_Ratnik_Autumn";
_init = "fia_sf_security_0 = this;";
_skill = 0.5;
_group = creategroup resistance;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5,6,7,8,9,10,11,12,13,15,16];
{
    _spawn = [[3804.12,12375.9,0.00148392], 10, 70] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    doStop fia_sf_security_0;
} foreach _array;

[fia_sf_security_0,resistance,true] execVM "functions\fnc_efa_faction_equip.sqf";



_group0 = createGroup [independent, true];

_object0 = createVehicle ["I_G_Van_02_transport_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object0 setVectorDirAndUp [[-0.645858,-0.763306,-0.01518],[0.00200409,-0.0215782,0.999765]];
_object0 setPosASL [3821.77,12363.4,34.4425];
[_object0, ["FIA1",1], ["Door_1_source",0,"Door_2_source",0,"Door_3_source",0,"Door_4_source",0,"Hide_Door_1_source",0,"Hide_Door_2_source",0,"Hide_Door_3_source",0,"Hide_Door_4_source",0,"lights_em_hide",0,"ladder_hide",1,"spare_tyre_holder_hide",1,"spare_tyre_hide",1,"reflective_tape_hide",1,"roof_rack_hide",1,"LED_lights_hide",1,"sidesteps_hide",1,"rearsteps_hide",1,"side_protective_frame_hide",0,"front_protective_frame_hide",1,"beacon_front_hide",1,"beacon_rear_hide",1], true] call BIS_fnc_initVehicle;

clearItemCargoGlobal _object0;
clearWeaponCargoGlobal _object0;
clearMagazineCargoGlobal _object0;
clearBackpackCargoGlobal _object0;

{_object0 removeMagazineTurret (_x select [0, 2])} forEach magazinesAllTurrets _object0;
{_object0 addMagazineTurret _x} forEach [];
_object1 = createVehicle ["I_G_Van_02_transport_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object1 setVectorDirAndUp [[-0.681038,-0.731083,-0.0412919],[-0.0183552,-0.0393286,0.999058]];
_object1 setPosASL [3813.65,12354.8,34.2132];
[_object1, ["FIA2",1], ["Door_1_source",0,"Door_2_source",0,"Door_3_source",0,"Door_4_source",0,"Hide_Door_1_source",0,"Hide_Door_2_source",0,"Hide_Door_3_source",0,"Hide_Door_4_source",0,"lights_em_hide",0,"ladder_hide",1,"spare_tyre_holder_hide",1,"spare_tyre_hide",1,"reflective_tape_hide",1,"roof_rack_hide",1,"LED_lights_hide",1,"sidesteps_hide",1,"rearsteps_hide",1,"side_protective_frame_hide",0,"front_protective_frame_hide",1,"beacon_front_hide",1,"beacon_rear_hide",1], true] call BIS_fnc_initVehicle;

clearItemCargoGlobal _object1;
clearWeaponCargoGlobal _object1;
clearMagazineCargoGlobal _object1;
clearBackpackCargoGlobal _object1;

{_object1 removeMagazineTurret (_x select [0, 2])} forEach magazinesAllTurrets _object1;
{_object1 addMagazineTurret _x} forEach [];
_object2 = createVehicle ["I_G_Van_01_transport_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object2 setVectorDirAndUp [[0.648521,-0.760758,-0.0258413],[0.00580819,-0.0290017,0.999563]];
_object2 setPosASL [3820.88,12373.2,34.6468];
[_object2, ["Guerilla_04",1], [], true] call BIS_fnc_initVehicle;

clearItemCargoGlobal _object2;
clearWeaponCargoGlobal _object2;
clearMagazineCargoGlobal _object2;
clearBackpackCargoGlobal _object2;

{_object2 removeMagazineTurret (_x select [0, 2])} forEach magazinesAllTurrets _object2;
{_object2 addMagazineTurret _x} forEach [];
_object3 = createVehicle ["I_G_Offroad_01_armed_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object3 setVectorDirAndUp [[-0.603439,-0.797217,-0.0174935],[0.00335819,-0.0244785,0.999695]];
_object3 setPosASL [3805.68,12345.2,33.8432];
[_object3, ["Guerilla_10",1], ["Hide_Shield",1,"Hide_Rail",1,"HideDoor1",0,"HideDoor2",0,"HideDoor3",1,"HideBackpacks",1,"HideBumper1",0,"HideBumper2",1,"HideConstruction",1], true] call BIS_fnc_initVehicle;

clearItemCargoGlobal _object3;
clearWeaponCargoGlobal _object3;
clearMagazineCargoGlobal _object3;
clearBackpackCargoGlobal _object3;

{_object3 removeMagazineTurret (_x select [0, 2])} forEach magazinesAllTurrets _object3;

_object4 = _group0 createUnit ["I_Survivor_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object4 setPosASL [3756.51,12389.4,35.3072];
_object4 setDir 161.569;
_object4 setRank "PRIVATE";
_object4 setSkill 0.5;
_object4 setUnitPos "Auto";
_group0 selectLeader _object4;
doStop _object4;
['_object4_nextFrameHandle', 'onEachFrame', {
    params ["_unit"];
    _unit setUnitLoadout [["CUP_Famas_F1_Rail","","","",["CUP_25Rnd_556x45_Famas",25],[],""],[],[],["CUP_U_B_BDUv2_roll2_gloves_dirty_Alpenflage",[["CUP_HandGrenade_RGO",1,1],["CUP_25Rnd_556x45_Famas",1,25]]],["CUP_V_B_Interceptor_Grenadier_Olive",[["CUP_25Rnd_556x45_Famas",6,25],["CUP_PipeBomb_M",2,1]]],[],"CUP_H_SLA_BeretRed","CUP_Beard_Black",[],["","","","","",""]];
    _unit call BIN_fnc_CBRNHoseInit;
    ['_object4_nextFrameHandle', 'onEachFrame'] call BIS_fnc_removeStackedEventHandler;
}, [_object4]] call BIS_fnc_addStackedEventHandler;

waitUntil {sleep 2; !alive _object0 and !alive _object1 and !alive _object2 and !alive _object3};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_kill_fia","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";