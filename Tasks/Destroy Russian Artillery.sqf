params["_side"];

if("task_destroy_russian_artillery" call BIS_fnc_taskState == "ASSIGNED" or "task_destroy_russian_artillery" call BIS_fnc_taskState == "CREATED" or "task_destroy_russian_artillery" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_destroy_russian_artillery" call BIS_fnc_taskCompleted) exitWith {["task_destroy_russian_artillery"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Destroy Russian Artillery.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;

_taskDescription = format["The russians are giving the ACP 3 artillery cannons, intercept the deal and destroy them. Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_destroy_russian_artillery",'destroy'] call BIS_fnc_taskSetType;

[side player, ["task_destroy_russian_artillery"], [_taskDescription, "MAIN QUEST: Destroy Artillery", _taskMarker], [21885.9,20992,20.8237], 1, 3, true] call BIS_fnc_taskCreate;
["task_destroy_russian_artillery",'destroy'] call BIS_fnc_taskSetType;

_taskMarker = ["task_destroy_russian_artillery",'destroy'] call BIS_fnc_taskSetType;


_skill = 0.5;
_rank = "PRIVATE";
_array = [1,2,3,4,5,6,7,8];
_group = createGroup[east,true];
{
    _init = "Russian_Defender_0 = this;";
    _spawn = [[21862.7,20948.4,0], 7, 100] call BIS_fnc_findSafePos;
    _type = selectRandom 
        [
			"CUP_O_RU_Soldier_Ratnik_Autumn", 
			"CUP_O_RU_Soldier_AT_Ratnik_Autumn", 
			"CUP_O_RU_Soldier_SL_Ratnik_Autumn", 
			"CUP_O_RU_Soldier_AR_Ratnik_Autumn", 
			"CUP_O_RU_Soldier_Medic_Ratnik_Autumn", 
			"CUP_O_RU_Soldier_Marksman_Ratnik_Autumn"
        ];
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    doStop Russian_Defender_0;
} foreach _array;

_type = "CUP_O_RU_Survivor_Ratnik_Autumn";
_init = "acp_sf_security_0 = this;";
_skill = 0.4;
_group = creategroup east;
_rank = "PRIVATE";
_spawn = [0,0,0];
_array = [1,2,3,4,5,6,7,8,9,10,11,12];
{
    _spawn = [[21909.2,21027.5,0], 12, 150] call BIS_fnc_findSafePos;
    _type createUnit [_spawn,_group,_init,_skill,_rank];
    doStop acp_sf_security_0;
} foreach _array;

[acp_sf_security_0,east,true] execVM "functions\fnc_efa_faction_equip.sqf";

_group0 = createGroup [east, true];
_group1 = createGroup [east, true];

_vich0 = createVehicle ["RHS_BM21_MSV_01", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_vich0 setVectorDirAndUp [[0.120869,0.992035,0.035462],[-0.00790169,-0.0347613,0.999364]];
_vich0 setPosASL [21801.5,20849.5,3];

_vich1 = createVehicle ["rhs_2s1_at_tv", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_vich1 setVectorDirAndUp [[0.000159542,0.998389,0.0567443],[-0.0481122,-0.0566709,0.997233]];
_vich1 setPosASL [21793.6,20850.4,3];

_vich2 = createVehicle ["rhs_9k79", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_vich2 setVectorDirAndUp [[-5.96719e-005,0.998247,0.0591808],[-0.00504947,-0.0591803,0.998234]];
_vich2 setPosASL [21808.9,20845,3];

_object3 = _group0 createUnit ["rhs_msv_emr_officer_armored", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object3 setPosASL [21848.7,20928.5,13.2056];
_object3 setDir 186.886;
_object3 setRank "PRIVATE";
_object3 setSkill 0.7;
_object3 setUnitPos "Auto";
doStop _object3;

_object4 = _group1 createUnit ["CUP_O_INS_Pilot", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object4 setPosASL [21848.4,20926.1,13.2056];
_object4 setDir 12.0948;
_object4 setRank "PRIVATE";
_object4 setSkill 0.7;
doStop _object4;
[_object4,east,true] execVM "functions\fnc_efa_faction_equip.sqf";




_group0 = createGroup [independent, true];
_group1 = createGroup [independent, true];
_group2 = createGroup [independent, true];

_object0 = _group0 createUnit ["CUP_I_GUE_Commander", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object0 setPosASL [21728.2,21158.5,32.9258];
_object0 setDir 135.504;
_object0 setRank "SERGEANT";
_object0 setSkill 0.7;
_object0 setUnitPos "Auto";
_group0 selectLeader _object0;

_object1 = _group0 createUnit ["CUP_I_GUE_Soldier_GL", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object1 setPosASL [21722.3,21156,31.2363];
_object1 setDir 153.171;
_object1 setRank "CORPORAL";
_object1 setSkill 0.7;
_object1 setUnitPos "Auto";

_object2 = _group0 createUnit ["CUP_I_GUE_Soldier_AR", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object2 setPosASL [21725.2,21163.2,33.8684];
_object2 setDir 73.3997;
_object2 setRank "CORPORAL";
_object2 setSkill 0.7;
_object2 setUnitPos "Auto";

_object3 = _group0 createUnit ["CUP_I_GUE_Soldier_AKSU", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object3 setPosASL [21715.8,21153.1,29.4324];
_object3 setDir 12.1882;
_object3 setRank "PRIVATE";
_object3 setSkill 0.7;
_object3 setUnitPos "Auto";


_object4 = _group0 createUnit ["CUP_I_GUE_Soldier_AKS74", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object4 setPosASL [21721.4,21168.8,34.9717];
_object4 setDir 90.6011;
_object4 setRank "PRIVATE";
_object4 setSkill 0.7;
_object4 setUnitPos "Auto";

_object5 = _group0 createUnit ["CUP_I_GUE_Soldier_GL", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object5 setPosASL [21710,21149.5,27.6276];
_object5 setDir 6.21471;
_object5 setRank "PRIVATE";
_object5 setSkill 0.7;
_object5 setUnitPos "Auto";

_object6 = _group0 createUnit ["CUP_I_GUE_Soldier_AKM", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object6 setPosASL [21717.8,21174.5,36.1975];
_object6 setDir 111.272;
_object6 setRank "PRIVATE";
_object6 setSkill 0.7;
_object6 setUnitPos "Auto";

_object7 = _group1 createUnit ["CUP_I_GUE_Commander", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object7 setPosASL [22173.4,21263.3,42.9982];
_object7 setDir 270.071;
_object7 setRank "SERGEANT";
_object7 setSkill 0.7;
_object7 setUnitPos "Auto";
_group1 selectLeader _object7;

_object8 = _group1 createUnit ["CUP_I_GUE_Soldier_GL", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object8 setPosASL [22179.6,21261.6,41.0683];
_object8 setDir 191.416;
_object8 setRank "CORPORAL";
_object8 setSkill 0.7;
_object8 setUnitPos "Auto";

_object9 = _group1 createUnit ["CUP_I_GUE_Soldier_AR", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object9 setPosASL [22173,21256.9,43.0495];
_object9 setDir 270.745;
_object9 setRank "CORPORAL";
_object9 setSkill 0.7;
_object9 setUnitPos "Auto";

_object10 = _group1 createUnit ["CUP_I_GUE_Soldier_AKSU", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object10 setPosASL [22185.7,21260.1,39.2795];
_object10 setDir 206.681;
_object10 setRank "PRIVATE";
_object10 setSkill 0.7;
_object10 setUnitPos "Auto";

_object11 = _group1 createUnit ["CUP_I_GUE_Soldier_AKS74", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object11 setPosASL [22173,21250.1,43.2889];
_object11 setDir 72.9021;
_object11 setRank "PRIVATE";
_object11 setSkill 0.7;
_object11 setUnitPos "Auto";

_object12 = _group1 createUnit ["CUP_I_GUE_Soldier_GL", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object12 setPosASL [22191.8,21259.5,37.4823];
_object12 setDir 281.907;
_object12 setRank "PRIVATE";
_object12 setSkill 0.7;
_object12 setUnitPos "Auto";

_object14 = _group2 createUnit ["CUP_I_GUE_Commander", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object14 setPosASL [22161.7,20826.1,50.9889];
_object14 setDir 322.359;
_object14 setRank "SERGEANT";
_object14 setSkill 0.7;
_object14 setUnitPos "Auto";
_group2 selectLeader _object14;


_object15 = _group2 createUnit ["CUP_I_GUE_Soldier_GL", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object15 setPosASL [22167.7,20824.7,50.7905];
_object15 setDir 323.21;
_object15 setRank "CORPORAL";
_object15 setSkill 0.7;
_object15 setUnitPos "Auto";


_object16 = _group2 createUnit ["CUP_I_GUE_Soldier_AR", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object16 setPosASL [22160.7,20819.6,50.5073];
_object16 setDir 271.756;
_object16 setRank "CORPORAL";
_object16 setSkill 0.7;
_object16 setUnitPos "Auto";

_object17 = _group2 createUnit ["CUP_I_GUE_Soldier_AKSU", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object17 setPosASL [22173.7,20823,50.6118];
_object17 setDir 31.4632;
_object17 setRank "PRIVATE";
_object17 setSkill 0.7;

_object18 = _group2 createUnit ["CUP_I_GUE_Soldier_AKS74", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object18 setPosASL [22159.9,20813.3,49.7541];
_object18 setDir 99.9908;
_object18 setRank "PRIVATE";
_object18 setSkill 0.7;
_object18 setUnitPos "Auto";

_object19 = _group2 createUnit ["CUP_I_GUE_Soldier_GL", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object19 setPosASL [22179.3,20820.8,50.4234];
_object19 setDir 32.2078;
_object19 setRank "PRIVATE";
_object19 setSkill 0.7;
_object19 setUnitPos "Auto";

_object20 = _group2 createUnit ["CUP_I_GUE_Soldier_AKM", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object20 setPosASL [22155,20807.2,49.0375];
_object20 setDir 144.411;
_object20 setRank "PRIVATE";
_object20 setSkill 0.7;
_object20 setUnitPos "Auto";

[_object0,resistance,true] execVM "functions\fnc_efa_faction_equip.sqf";
[_object7,resistance,true] execVM "functions\fnc_efa_faction_equip.sqf";
[_object14,resistance,true] execVM "functions\fnc_efa_faction_equip.sqf";

_unitTaskPos = [21885.9,20992,20.8237] nearEntities 1000;
{
	_x enableSimulationGlobal false;
} foreach _unitTaskPos;

waitUntil {sleep 2; player distance _object15 < 5000};

{
	_x enableSimulationGlobal true;
} foreach _unitTaskPos;

_waypoint = [_group0, 0];
_waypoint = _group0 addWaypoint [[0, 0, 0], -1];
_waypoint setWaypointPosition [[21884.9,20992,20.8237], -1];

_waypoint = [_group1, 0];
_waypoint = _group1 addWaypoint [[0, 0, 0], -1];
_waypoint setWaypointPosition [[21885.9,20992,20.8237], -1];

_waypoint = [_group2, 0];
_waypoint = _group2 addWaypoint [[0, 0, 0], -1];
_waypoint setWaypointPosition [[22164.8,20828.9,51.0662], -1];

waitUntil {sleep 2; !alive _vich0 and !alive _vich1 and !alive _vich2};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 25;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_destroy_russian_artillery","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";