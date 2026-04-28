params["_side"];

if("task_kill_pmc" call BIS_fnc_taskState == "ASSIGNED" or "task_kill_pmc" call BIS_fnc_taskState == "CREATED" or "task_kill_pmc" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{[_side] execVM "functions\fnc_tasks.sqf"};
if("task_kill_pmc" call BIS_fnc_taskCompleted) exitWith {["task_kill_pmc"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Eliminate PMC Group.sqf"};

_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 7;

_group = creategroup [_side,true];
_skill = 1;
_rank = "PRIVATE";
_spawn = selectRandom[[3704.9,12211,0],[3939.85,12871.6,0],[4010.23,13179.7,0],[4159.29,13392,0],[10108.3,11339.7,0],[10612,12211.4,0],[9331.18,12515.8,0],[10481.7,11481.2,0],[11323.2,15338,0],[12378.2,14977.2,0],[17431.2,13165.9,0],[16823.9,12701.1,0],[17505.4,12248.4,0],[17412.2,13695.3,0],[9469.89,20314.1,0],[10231.4,19068.3,0]];

"CUP_I_PMC_Soldier_GL" createUnit [_spawn,_group,"pmc_CUP_I_PMC_Soldier_GL = this;",0.5,"PRIVATE"];
"CUP_I_PMC_Engineer" createUnit [pmc_CUP_I_PMC_Soldier_GL,group pmc_CUP_I_PMC_Soldier_GL,"pmc_CUP_I_PMC_Engineer = this;",0.5,"PRIVATE"];
"CUP_I_PMC_Crew" createUnit [pmc_CUP_I_PMC_Soldier_GL,group pmc_CUP_I_PMC_Soldier_GL,"pmc_CUP_I_PMC_Crew = this;",0.5,"PRIVATE"];
"CUP_I_PMC_Soldier_MG_PKM" createUnit [pmc_CUP_I_PMC_Soldier_GL,group pmc_CUP_I_PMC_Soldier_GL,"pmc_CUP_I_PMC_Soldier_MG_PKM = this;",0.5,"PRIVATE"];
[group pmc_CUP_I_PMC_Soldier_GL, getPos pmc_CUP_I_PMC_Soldier_GL, 600] call BIS_fnc_taskPatrol;

{
	removeAllWeapons _x;
	removeAllItems _x;
	removeAllAssignedItems _x;
	removeUniform _x;
	removeVest _x;
	removeBackpack _x;
	removeHeadgear _x;
	removeGoggles _x;

	switch (_side) do
	{
		case east:
		{
			private["_uniforms","_vests","_headgears","_facewears","_weapons"];
			_uniforms = selectRandom["CUP_U_O_RUS_M88_MSV","CUP_U_O_RUS_M88_MSV_rolled_up"];
			_vests = selectRandom["CUP_V_CPC_weaponsbelt_coy","CUP_V_CPC_tlbelt_coy"];
			_headgears = selectRandom["CUP_H_SLA_Beret","CUP_H_PMC_Cap_Tan"];
			_facewears = selectRandom["CUP_G_Scarf_Face_Tan","CUP_Beard_Brown"];
			_weapons = selectRandom["CUP_arifle_AK12_black","CUP_arifle_AK74M_railed_afg"];
			_x addWeapon _weapons;
			_x addPrimaryWeaponItem "rhs_30Rnd_545x39_7N6_AK";
			_x forceAddUniform _uniforms;
			_x addVest _vests;
			for "_i" from 1 to 3 do {_x addItemToUniform "FirstAidKit";};
			if(selectRandom[1,2] == 1) then
			{
				_x addItemToUniform "CUP_HandGrenade_RGO";
				if(selectRandom[1,2] == 1) then
				{
					_x addItemToUniform "SmokeShell";
					_x addItemToUniform "rhs_mag_rgd5";
				};
			};
			for "_i" from 1 to 5 do {_x addItemToVest "rhs_30Rnd_545x39_7N6_AK";};
			_x addHeadgear _headgears;
			_x addGoggles _facewears;
		};
		case resistance:
		{
			private["_uniforms","_vests","_headgears","_facewears","_weapons"];
			_uniforms = selectRandom["CUP_U_B_BDUv2_roll2_gloves_dirty_Alpenflage","CUP_U_B_BDUv2_gloves_Alpenflage","CUP_U_B_BDUv2_roll2_gloves_Alpenflage"];
			_vests = selectRandom["CUP_V_RUS_Smersh_New_Light","CUP_V_CZ_NPP2006_nk_des","rhsusf_plateframe_rifleman"];
			_headgears = selectRandom["CUP_H_US_BOONIE_Alpenflage","CUP_H_SLA_BeretRed","CUP_H_Ger_M92_Tan_GG_CB"];
			_facewears = selectRandom["rvg_bandanaAvi_3","CUP_G_ESS_BLK_Scarf_Face_Red","rhs_balaclava"];
			_weapons = selectRandom["CUP_arifle_FNFAL5061_wooden","CUP_arifle_FNFAL","CUP_arifle_FNFAL_railed_desert"];
			_x addWeapon _weapons;
			_x addPrimaryWeaponItem "rhs_30Rnd_545x39_7N6_AK";
			_x forceAddUniform _uniforms;
			_x addVest _vests;
			for "_i" from 1 to 3 do {_x addItemToUniform "FirstAidKit";};
			if(selectRandom[1,2] == 1) then
			{
				_x addItemToUniform "CUP_HandGrenade_RGO";
				if(selectRandom[1,2] == 1) then
				{
					_x addItemToUniform "SmokeShell";
					_x addItemToUniform "rhs_mag_rgd5";
				};
			};
			for "_i" from 1 to 5 do {_x addItemToVest "CUP_20Rnd_762x51_FNFAL_M";};
			_x addHeadgear _headgears;
			_x addGoggles _facewears;
		};
		case west:
		{
			private["_uniforms","_vests","_headgears","_facewears","_weapons"];
			_uniforms = selectRandom["CUP_U_B_BDUv2_roll2_gloves_dirty_Alpenflage","CUP_U_B_BDUv2_gloves_Alpenflage","CUP_U_B_BDUv2_roll2_gloves_Alpenflage"];
			_vests = selectRandom["CUP_V_RUS_Smersh_New_Light","CUP_V_CZ_NPP2006_nk_des","rhsusf_plateframe_rifleman"];
			_headgears = selectRandom["CUP_H_US_BOONIE_Alpenflage","CUP_H_SLA_BeretRed","CUP_H_Ger_M92_Tan_GG_CB"];
			_facewears = selectRandom["rvg_bandanaAvi_3","CUP_G_ESS_BLK_Scarf_Face_Red","rhs_balaclava"];
			_weapons = selectRandom["CUP_arifle_FNFAL5061_wooden","CUP_arifle_FNFAL","CUP_arifle_FNFAL_railed_desert"];
			_x addWeapon _weapons;
			_x addPrimaryWeaponItem "rhs_30Rnd_545x39_7N6_AK";
			_x forceAddUniform _uniforms;
			_x addVest _vests;
			for "_i" from 1 to 3 do {_x addItemToUniform "FirstAidKit";};
			if(selectRandom[1,2] == 1) then
			{
				_x addItemToUniform "CUP_HandGrenade_RGO";
				if(selectRandom[1,2] == 1) then
				{
					_x addItemToUniform "SmokeShell";
					_x addItemToUniform "rhs_mag_rgd5";
				};
			};
			for "_i" from 1 to 5 do {_x addItemToVest "CUP_20Rnd_762x51_FNFAL_M";};
			_x addHeadgear _headgears;
			_x addGoggles _facewears;
		};
	};
} foreach units group pmc_CUP_I_PMC_Soldier_GL;

_taskDescription = format["Reward: $%1", _MoneyGainTimes];
_taskMarker = ["task_kill_pmc",'kill'] call BIS_fnc_taskSetType;

_playerSide = side player;
switch (side player) do
{
	case east:
	{
		[_playerSide, ["task_kill_pmc"], [_taskDescription, "Ambush the FIA special forces patrol", _taskMarker], pmc_CUP_I_PMC_Soldier_GL, 1, 3, true] call BIS_fnc_taskCreate;
		["task_kill_pmc",'kill'] call BIS_fnc_taskSetType;
	};
	case west:
	{
		[_playerSide, ["task_kill_pmc"], [_taskDescription, "Ambush the FIA special forces patrol", _taskMarker], pmc_CUP_I_PMC_Soldier_GL, 1, 3, true] call BIS_fnc_taskCreate;
		["task_kill_pmc",'kill'] call BIS_fnc_taskSetType;
	};
	case resistance:
	{
		[_playerSide, ["task_kill_pmc"], [_taskDescription, "Ambush the ACP special forces patrol", _taskMarker], pmc_CUP_I_PMC_Soldier_GL, 1, 3, true] call BIS_fnc_taskCreate;
		["task_kill_pmc",'kill'] call BIS_fnc_taskSetType;
	};
};

waitUntil{sleep 3; !alive pmc_CUP_I_PMC_Soldier_GL and !alive pmc_CUP_I_PMC_Engineer and !alive pmc_CUP_I_PMC_Crew and !alive pmc_CUP_I_PMC_Soldier_MG_PKM};

_oldCash = player getVariable "HG_Cash";
_MoneyGain = player getVariable "MoneyGain";
_MoneyGainTimes = _MoneyGain * 7;
player setVariable ["HG_Cash",_oldCash + _MoneyGainTimes];
["task_kill_pmc","SUCCEEDED"] call BIS_fnc_taskSetState;

_tasks_completed = player getvariable "tasks_completed";
player setVariable ["tasks_completed",_tasks_completed + 1];
[player] execVM "Perk System\XP\fnc_questXP.sqf";
